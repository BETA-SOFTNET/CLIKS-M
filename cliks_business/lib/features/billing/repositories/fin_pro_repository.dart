import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/token_service.dart';

class IcaiVerificationStatus {
  final String status;
  final String membershipNo;
  final String fullName;
  final String firmName;
  final String copNumber;
  final String email;
  final String copStatus;
  final String designation;
  final String region;
  final String address;

  const IcaiVerificationStatus({
    this.status = '',
    this.membershipNo = '',
    this.fullName = '',
    this.firmName = '',
    this.copNumber = '',
    this.email = '',
    this.copStatus = '',
    this.designation = '',
    this.region = '',
    this.address = '',
  });

  bool get isVerified {
    final s = status.toUpperCase();
    return s == 'VERIFIED' || s == 'APPROVED';
  }

  bool get isPendingReview {
    final s = status.toUpperCase();
    return s == 'PENDING_REVIEW' || s == 'PENDING';
  }

  factory IcaiVerificationStatus.fromJson(Map<String, dynamic> json) {
    String pick(List<String> keys) {
      for (final k in keys) {
        final v = json[k]?.toString().trim();
        if (v != null && v.isNotEmpty) return v;
      }
      return '';
    }

    return IcaiVerificationStatus(
      status: pick(['status']),
      membershipNo: pick(['membership_no', 'membershipNo']),
      fullName: pick(['full_name', 'fullName']),
      firmName: pick(['firm_name', 'firmName']),
      copNumber: pick(['cop_number', 'copNumber', 'membership_no', 'membershipNo']),
      email: pick(['email']),
      copStatus: pick(['cop_status', 'copStatus']),
      designation: pick(['associate_fellow', 'designation']),
      region: pick(['region', 'regional_council', 'chapter']),
      address: pick(['address', 'office_address']),
    );
  }
}

class CaInvitation {
  final String id;
  final String email;
  final String role;
  final String status;

  const CaInvitation({
    required this.id,
    this.email = '',
    this.role = '',
    this.status = 'pending',
  });

  factory CaInvitation.fromJson(Map<String, dynamic> json) {
    String firstNonEmpty(List<String> keys, {String fallback = ''}) {
      for (final k in keys) {
        final v = json[k]?.toString().trim();
        if (v != null && v.isNotEmpty) return v;
      }
      return fallback;
    }

    return CaInvitation(
      id: firstNonEmpty(['id', 'invitation_id', '_id']),
      email: firstNonEmpty([
        'email',
        'invitee_email',
        'inviter_email',
        'recipient_email',
        'sender_email',
        'auditor_email',
        'user_email',
        'to_email',
        'from_email',
      ]),
      role: firstNonEmpty(['role', 'designation', 'proposed_role'], fallback: 'auditor'),
      status: firstNonEmpty(['status', 'invitation_status'], fallback: 'pending'),
    );
  }
}

class CaClient {
  final String id;
  final String name;
  final String email;

  const CaClient({
    required this.id,
    this.name = '',
    this.email = '',
  });

  factory CaClient.fromJson(Map<String, dynamic> json) {
    return CaClient(
      id: json['id']?.toString().trim() ?? '',
      name: json['name']?.toString().trim() ?? '',
      email: json['email']?.toString().trim() ?? '',
    );
  }
}

class CaDocumentRequest {
  final String id;
  final String documentName;
  final String status;

  const CaDocumentRequest({
    required this.id,
    this.documentName = '',
    this.status = 'pending',
  });

  factory CaDocumentRequest.fromJson(Map<String, dynamic> json) {
    return CaDocumentRequest(
      id: json['id']?.toString().trim() ?? '',
      documentName: json['document_name']?.toString().trim() ?? '',
      status: json['status']?.toString().trim() ?? 'pending',
    );
  }
}

class ComplianceScanResult {
  final int score;
  final List<dynamic> issues;

  const ComplianceScanResult({
    this.score = 0,
    this.issues = const [],
  });

  factory ComplianceScanResult.fromJson(Map<String, dynamic> json) {
    final rawScore = json['score'];
    final score = rawScore is int
        ? rawScore
        : (rawScore is num
            ? rawScore.toInt()
            : int.tryParse(rawScore?.toString() ?? '') ?? 0);
    final issues = json['issues'] is List ? json['issues'] as List : const [];
    return ComplianceScanResult(score: score, issues: issues);
  }
}

class FinProBundleData {
  final IcaiVerificationStatus verification;
  final List<CaInvitation> incomingInvitations;
  final List<CaInvitation> outgoingInvitations;
  final List<CaClient> clients;
  final List<CaDocumentRequest> requests;

  const FinProBundleData({
    this.verification = const IcaiVerificationStatus(),
    this.incomingInvitations = const [],
    this.outgoingInvitations = const [],
    this.clients = const [],
    this.requests = const [],
  });
}

/// Repository for FIN-PRO (`/ca/*`) endpoints via
/// `https://api.cliksbusiness.com/api/v1`.
class FinProRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const FinProRepository({
    this.httpClient,
    this.tokenReader,
    this.refreshHandler,
    this.baseUrlOverride,
  });

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    required String accountKey,
    Map<String, dynamic>? body,
  }) async {
    final normalizedKey = accountKey.trim().toLowerCase();

    final response = await ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      baseUrlOverride: baseUrlOverride,
      httpClient: httpClient,
      tokenReader: tokenReader,
      accountKey: normalizedKey.isEmpty ? null : normalizedKey,
      refreshHandler: refreshHandler,
    );

    if (response['success'] == false) {
      final msg = response['message']?.toString().trim();
      throw ApiException(
        statusCode: 400,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'FIN-PRO request was rejected by the server.',
      );
    }
    return response;
  }

  Future<IcaiVerificationStatus> getVerificationStatus({
    required String accountKey,
  }) async {
    final res = await _request(
      method: 'GET',
      path: '/ca/icai-verification',
      accountKey: accountKey,
    );
    final raw = res['data'];
    if (raw is Map) {
      return IcaiVerificationStatus.fromJson(Map<String, dynamic>.from(raw));
    }
    return const IcaiVerificationStatus();
  }

  Future<IcaiVerificationStatus> submitIcaiVerification({
    required String accountKey,
    required String membershipNo,
    required String fullName,
    required String firmName,
    required String copNumber,
    String? email,
    String? copStatus,
    String? designation,
    String? region,
    String? address,
  }) async {
    if (membershipNo.trim().isEmpty ||
        fullName.trim().isEmpty ||
        firmName.trim().isEmpty ||
        copNumber.trim().isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Membership No, Full Name, Firm Name, and COP Number are required.',
      );
    }
    final body = <String, dynamic>{
      'membershipNo': membershipNo.trim(),
      'membership_no': membershipNo.trim(),
      'fullName': fullName.trim(),
      'full_name': fullName.trim(),
      'firmName': firmName.trim(),
      'firm_name': firmName.trim(),
      'copNumber': copNumber.trim(),
      if (email != null && email.trim().isNotEmpty) 'email': email.trim(),
      if (copStatus != null && copStatus.trim().isNotEmpty)
        'cop_status': copStatus.toUpperCase().contains('INACTIVE')
            ? 'INACTIVE'
            : 'ACTIVE',
      if (designation != null && designation.trim().isNotEmpty)
        'associate_fellow': designation.trim(),
      if (region != null && region.trim().isNotEmpty)
        'region': region.trim(),
      if (address != null && address.trim().isNotEmpty)
        'address': address.trim(),
    };
    final res = await _request(
      method: 'POST',
      path: '/ca/icai-verification',
      accountKey: accountKey,
      body: body,
    );
    final raw = res['data'];
    if (raw is Map) {
      return IcaiVerificationStatus.fromJson(Map<String, dynamic>.from(raw));
    }
    return IcaiVerificationStatus(
      status: 'PENDING_REVIEW',
      membershipNo: membershipNo.trim(),
      fullName: fullName.trim(),
      firmName: firmName.trim(),
      copNumber: copNumber.trim(),
      email: email?.trim() ?? '',
      copStatus: copStatus?.trim() ?? '',
      designation: designation?.trim() ?? '',
      region: region?.trim() ?? '',
      address: address?.trim() ?? '',
    );
  }

  Future<Map<String, dynamic>> activateFinPro({
    required String accountKey,
    String plan = 'Fin-Pro Solo',
  }) async {
    final res = await _request(
      method: 'POST',
      path: '/ca/activate-finpro',
      accountKey: accountKey,
      body: <String, dynamic>{'plan': plan},
    );
    final raw = res['data'];
    return raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
  }

  Future<List<CaInvitation>> listInvitations({
    required String accountKey,
    required bool incoming,
  }) async {
    final res = await _request(
      method: 'GET',
      path: incoming ? '/ca/invitations/incoming' : '/ca/invitations/outgoing',
      accountKey: accountKey,
    );
    final raw = res['data'] ?? res['invitations'];
    List<dynamic>? list;
    if (raw is List) {
      list = raw;
    } else if (raw is Map) {
      final map = Map<String, dynamic>.from(raw);
      final nested = map['invitations'] ??
          map['items'] ??
          map['rows'] ??
          map['data'] ??
          map['requests'];
      if (nested is List) list = nested;
    }
    if (list == null) return const [];
    return list
        .whereType<Map>()
        .map((m) => CaInvitation.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<CaInvitation> inviteAuditor({
    required String accountKey,
    required String email,
    String role = 'auditor',
  }) async {
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty || !trimmedEmail.contains('@')) {
      throw const ApiException(
        statusCode: 400,
        message: 'Enter a valid auditor email address.',
      );
    }
    final res = await _request(
      method: 'POST',
      path: '/ca/invitations',
      accountKey: accountKey,
      body: <String, dynamic>{
        'email': email.trim(),
        'role': role.trim(),
      },
    );
    final raw = res['data'];
    if (raw is Map) {
      return CaInvitation.fromJson(Map<String, dynamic>.from(raw));
    }
    return CaInvitation(id: '', email: email.trim(), role: role.trim());
  }

  Future<void> acceptInvitation({
    required String accountKey,
    required String id,
  }) async {
    await _request(
      method: 'POST',
      path: '/ca/invitations/${Uri.encodeComponent(id)}/accept',
      accountKey: accountKey,
    );
  }

  Future<void> revokeInvitation({
    required String accountKey,
    required String id,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/ca/invitations/${Uri.encodeComponent(id)}',
      accountKey: accountKey,
    );
  }

  Future<List<CaClient>> listClients({required String accountKey}) async {
    final res = await _request(
      method: 'GET',
      path: '/ca/clients',
      accountKey: accountKey,
    );
    final raw = res['data'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((m) => CaClient.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<List<CaDocumentRequest>> listRequests({
    required String accountKey,
  }) async {
    final res = await _request(
      method: 'GET',
      path: '/ca/requests',
      accountKey: accountKey,
    );
    final raw = res['data'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((m) => CaDocumentRequest.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<void> uploadRequestedDocument({
    required String accountKey,
    required String requestId,
    required String fileName,
    required Uint8List bytes,
  }) async {
    if (requestId.trim().isEmpty || bytes.isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Request ID and a non-empty file are required.',
      );
    }
    final token = await TokenService.getCliksAccessToken(accountKey: accountKey);
    if (token == null || token.trim().isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Sign in again to upload documents.',
      );
    }
    final uri = Uri.parse(
      '${baseUrlOverride ?? ApiClient.resolveCliksPaymentsBaseUrl()}/ca/requests/${Uri.encodeComponent(requestId)}/upload',
    );
    final req = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $token'
      ..headers['Accept'] = 'application/json'
      ..files.add(
        http.MultipartFile.fromBytes('file', bytes, filename: fileName),
      );

    final ownsClient = httpClient == null;
    final client = httpClient ?? http.Client();
    try {
      final streamed = await client.send(req);
      final body = await streamed.stream.bytesToString();
      if (streamed.statusCode < 200 || streamed.statusCode >= 300) {
        String msg = 'Upload failed (${streamed.statusCode})';
        try {
          final decoded = jsonDecode(body);
          if (decoded is Map && decoded['message'] != null) {
            msg = decoded['message'].toString();
          }
        } catch (_) {}
        throw ApiException(statusCode: streamed.statusCode, message: msg);
      }
    } finally {
      if (ownsClient) client.close();
    }
  }

  Future<ComplianceScanResult> runComplianceScan({
    required String accountKey,
    required int clientId,
  }) async {
    final res = await _request(
      method: 'POST',
      path: '/ca/compliance-scan',
      accountKey: accountKey,
      body: <String, dynamic>{'client_id': clientId},
    );
    final raw = res['data'];
    if (raw is Map) {
      return ComplianceScanResult.fromJson(Map<String, dynamic>.from(raw));
    }
    return const ComplianceScanResult();
  }

  Future<FinProBundleData> fetchAll({required String accountKey}) async {
    var verification = const IcaiVerificationStatus();
    var incoming = const <CaInvitation>[];
    var outgoing = const <CaInvitation>[];
    var clients = const <CaClient>[];
    var requests = const <CaDocumentRequest>[];

    await Future.wait([
      getVerificationStatus(accountKey: accountKey)
          .then((v) => verification = v)
          .catchError((_) => verification),
      listInvitations(accountKey: accountKey, incoming: true)
          .then((v) => incoming = v)
          .catchError((_) => incoming),
      listInvitations(accountKey: accountKey, incoming: false)
          .then((v) => outgoing = v)
          .catchError((_) => outgoing),
      listClients(accountKey: accountKey)
          .then((v) => clients = v)
          .catchError((_) => clients),
      listRequests(accountKey: accountKey)
          .then((v) => requests = v)
          .catchError((_) => requests),
    ]);

    return FinProBundleData(
      verification: verification,
      incomingInvitations: incoming,
      outgoingInvitations: outgoing,
      clients: clients,
      requests: requests,
    );
  }
}
