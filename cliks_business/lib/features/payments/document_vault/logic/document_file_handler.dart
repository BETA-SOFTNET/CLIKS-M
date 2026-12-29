import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

import '../models/document_file_reference.dart';

/// Raw selected file data abstracted away from platform-specific file paths.
class PickedVaultFileInput {
  final String fileName;
  final int sizeBytes;
  final Uint8List? bytes;
  final String? explicitExtension;
  final String? mimeType;

  const PickedVaultFileInput({
    required this.fileName,
    required this.sizeBytes,
    this.bytes,
    this.explicitExtension,
    this.mimeType,
  });
}

/// Validation outcome for a single picked file.
class VaultFileValidationResult {
  final bool isValid;
  final String? errorMessage;
  final DocumentFileReference? fileReference;
  final String? suggestedTitle;

  const VaultFileValidationResult._({
    required this.isValid,
    this.errorMessage,
    this.fileReference,
    this.suggestedTitle,
  });

  factory VaultFileValidationResult.valid({
    required DocumentFileReference reference,
    required String suggestedTitle,
  }) {
    return VaultFileValidationResult._(
      isValid: true,
      fileReference: reference,
      suggestedTitle: suggestedTitle,
    );
  }

  factory VaultFileValidationResult.invalid(String errorMessage) {
    return VaultFileValidationResult._(
      isValid: false,
      errorMessage: errorMessage,
    );
  }
}

/// Outcome of a frontend file-picker session.
class VaultPickBatchResult {
  final bool cancelled;
  final String? pickerError;
  final List<VaultFileValidationResult> items;

  const VaultPickBatchResult({
    this.cancelled = false,
    this.pickerError,
    this.items = const [],
  });
}

/// Frontend-only file picker & validation utility supporting PDF, images, Word, and spreadsheets.
class DocumentFileHandler {
  DocumentFileHandler({
    this.maxFileSizeBytes = defaultMaxFileSizeBytes,
    this.customPicker,
  });

  /// Configurable upload size limit (defaults to 25 MB).
  static const int defaultMaxFileSizeBytes = 25 * 1024 * 1024;

  static const List<String> allowedExtensions = [
    'pdf',
    'jpg',
    'jpeg',
    'png',
    'doc',
    'docx',
    'xls',
    'xlsx',
  ];

  static const Map<String, Set<String>> _expectedMimePrefixes = {
    'pdf': {'application/pdf'},
    'jpg': {'image/jpeg', 'image/jpg'},
    'jpeg': {'image/jpeg', 'image/jpg'},
    'png': {'image/png'},
    'doc': {'application/msword', 'application/octet-stream'},
    'docx': {
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
      'application/zip',
      'application/octet-stream',
    },
    'xls': {'application/vnd.ms-excel', 'application/octet-stream'},
    'xlsx': {
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
      'application/zip',
      'application/octet-stream',
    },
  };

  final int maxFileSizeBytes;
  final Future<List<PickedVaultFileInput>?> Function({
    required bool allowMultiple,
  })?
  customPicker;

  int _idSeed = 0;

  /// Opens the platform file picker cleanly, handling cancellations and errors safely.
  Future<VaultPickBatchResult> pickAndValidateFiles({
    bool allowMultiple = true,
  }) async {
    try {
      final picked = customPicker != null
          ? await customPicker!(allowMultiple: allowMultiple)
          : await _pickWithFilePicker(allowMultiple: allowMultiple);

      if (picked == null || picked.isEmpty) {
        return const VaultPickBatchResult(cancelled: true);
      }

      final validated = picked.map(validatePickedFile).toList();
      return VaultPickBatchResult(items: validated);
    } catch (_) {
      return const VaultPickBatchResult(
        pickerError:
            'Unable to select files right now. Please try selecting a valid document again.',
      );
    }
  }

  Future<List<PickedVaultFileInput>?> _pickWithFilePicker({
    required bool allowMultiple,
  }) async {
    final List<PlatformFile> files;
    if (allowMultiple) {
      files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
      );
    } else {
      final single = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
      );
      files = single != null ? [single] : const [];
    }

    if (files.isEmpty) {
      return null;
    }

    return Future.wait(
      files.map((pf) async {
        final bytes = await pf.readAsBytes();
        final length = pf.lengthSync() ?? await pf.length() ?? bytes.length;
        return PickedVaultFileInput(
          fileName: pf.name,
          sizeBytes: length,
          bytes: bytes,
          explicitExtension: pf.extension,
          mimeType: detectMimeType(pf.extension ?? extractExtension(pf.name)),
        );
      }),
    );
  }

  /// Validates a picked file against name, extension, MIME type, non-empty size, and size cap.
  VaultFileValidationResult validatePickedFile(PickedVaultFileInput input) {
    final sanitizedName = input.fileName.trim();
    if (sanitizedName.isEmpty) {
      return VaultFileValidationResult.invalid(
        'Selected file has an empty or invalid filename.',
      );
    }

    final ext = (input.explicitExtension ?? extractExtension(sanitizedName))
        .trim()
        .toLowerCase()
        .replaceFirst('.', '');

    if (ext.isEmpty || !allowedExtensions.contains(ext)) {
      return VaultFileValidationResult.invalid(
        '"$sanitizedName" uses an unsupported file format. Allowed formats: PDF, JPG, JPEG, PNG, DOC, DOCX, XLS, XLSX.',
      );
    }

    final byteLength = input.bytes?.length ?? input.sizeBytes;
    if (byteLength <= 0 || input.sizeBytes <= 0) {
      return VaultFileValidationResult.invalid(
        '"$sanitizedName" is empty (0 bytes). Please choose a valid non-empty file.',
      );
    }

    if (byteLength > maxFileSizeBytes) {
      final limitMb = (maxFileSizeBytes / (1024 * 1024)).round();
      return VaultFileValidationResult.invalid(
        '"$sanitizedName" exceeds the $limitMb MB file size limit. Please select a smaller file.',
      );
    }

    final normalizedMime = input.mimeType?.trim().toLowerCase();
    if (normalizedMime != null && normalizedMime.isNotEmpty) {
      final allowedMimes = _expectedMimePrefixes[ext];
      if (allowedMimes != null && !allowedMimes.contains(normalizedMime)) {
        return VaultFileValidationResult.invalid(
          '"$sanitizedName" MIME type ($normalizedMime) does not match its .$ext extension.',
        );
      }
    }

    _idSeed += 1;
    final ref = DocumentFileReference(
      id: 'fileref_${DateTime.now().microsecondsSinceEpoch}_$_idSeed',
      fileName: sanitizedName,
      fileExtension: ext,
      sizeBytes: byteLength,
      mimeType: normalizedMime ?? detectMimeType(ext),
      bytes: input.bytes,
    );

    return VaultFileValidationResult.valid(
      reference: ref,
      suggestedTitle: suggestTitleFromFilename(sanitizedName),
    );
  }

  static String extractExtension(String filename) {
    final idx = filename.lastIndexOf('.');
    if (idx < 0 || idx == filename.length - 1) return '';
    return filename.substring(idx + 1).toLowerCase();
  }

  static String suggestTitleFromFilename(String filename) {
    final dot = filename.lastIndexOf('.');
    final base = dot > 0 ? filename.substring(0, dot) : filename;
    final cleaned = base.replaceAll(RegExp(r'[_-]+'), ' ').trim();
    if (cleaned.isEmpty) return 'Financial Document';
    return cleaned
        .split(RegExp(r'\s+'))
        .map(
          (w) => w.isEmpty
              ? w
              : '${w[0].toUpperCase()}${w.length > 1 ? w.substring(1) : ''}',
        )
        .join(' ');
  }

  static String detectMimeType(String extension) {
    switch (extension.trim().toLowerCase().replaceFirst('.', '')) {
      case 'pdf':
        return 'application/pdf';
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'doc':
        return 'application/msword';
      case 'docx':
        return 'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      case 'xls':
        return 'application/vnd.ms-excel';
      case 'xlsx':
        return 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
      default:
        return 'application/octet-stream';
    }
  }

  static String formatFileSize(int bytes) {
    if (bytes <= 0) return '0 B';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
