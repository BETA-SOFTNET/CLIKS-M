import 'dart:io';

Future<String?> loadMyPlansJson(String key) async {
  try {
    final file = _resolveFile(key);
    if (file != null && await file.exists()) {
      return await file.readAsString();
    }
  } catch (_) {}
  return null;
}

Future<void> saveMyPlansJson(String key, String value) async {
  try {
    final file = _resolveFile(key);
    if (file != null) {
      await file.writeAsString(value);
    }
  } catch (_) {}
}

File? _resolveFile(String key) {
  try {
    final dir = Directory('${Directory.systemTemp.path}/com.cliks.business');
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return File('${dir.path}/$key.json');
  } catch (_) {
    return null;
  }
}
