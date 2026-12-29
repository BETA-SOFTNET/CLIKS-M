import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

@immutable
class SupportTicket {
  final String id;
  final String subject;
  final String description;
  final String status;
  final String priority;
  final String? agentId;
  final String? adminNote;
  final String? resolutionNotes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SupportTicket({
    required this.id,
    required this.subject,
    required this.description,
    required this.status,
    required this.priority,
    this.agentId,
    this.adminNote,
    this.resolutionNotes,
    this.createdAt,
    this.updatedAt,
  });

  factory SupportTicket.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] ?? json['_id'] ?? '').toString().trim();
    if (id.isEmpty) {
      throw const FormatException('Support ticket is missing its id.');
    }
    final subject = (json['subject'] ?? json['title'] ?? '').toString().trim();
    final description =
        (json['description'] ?? json['message'] ?? json['explanation'] ?? '')
            .toString()
            .trim();
    final status =
        (json['status'] ?? 'OPEN').toString().trim().toUpperCase();
    final priority =
        (json['priority'] ?? 'MEDIUM').toString().trim().toUpperCase();
    final rawAgent = json['agent_id'] ?? json['agentId'];
    final agentId = rawAgent == null
        ? null
        : (rawAgent.toString().trim().isEmpty
              ? null
              : rawAgent.toString().trim());
    final rawAdminNote = json['admin_note'] ?? json['adminNote'];
    final adminNote = rawAdminNote?.toString().trim();
    final rawResolution = json['resolution_notes'] ?? json['resolutionNotes'];
    final resolutionNotes = rawResolution?.toString().trim();

    DateTime? parseDate(dynamic raw) {
      final s = raw?.toString().trim();
      if (s == null || s.isEmpty) return null;
      final parsed = DateTime.tryParse(s);
      if (parsed == null) return null;
      return parsed.isUtc ? parsed.toLocal() : parsed;
    }

    return SupportTicket(
      id: id,
      subject: subject,
      description: description,
      status: status.isEmpty ? 'OPEN' : status,
      priority: priority.isEmpty ? 'MEDIUM' : priority,
      agentId: agentId,
      adminNote: (adminNote == null || adminNote.isEmpty) ? null : adminNote,
      resolutionNotes:
          (resolutionNotes == null || resolutionNotes.isEmpty)
              ? null
              : resolutionNotes,
      createdAt: parseDate(json['created_at'] ?? json['createdAt']),
      updatedAt: parseDate(json['updated_at'] ?? json['updatedAt']),
    );
  }
}

class SupportTicketsRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final String? baseUrlOverride;

  const SupportTicketsRepository({
    this.httpClient,
    this.tokenReader,
    this.baseUrlOverride,
  });

  Future<List<SupportTicket>> listTickets({
    required String accountKey,
  }) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Sign in to view your support tickets.',
      );
    }

    final response = await ApiClient.requestCliksJson(
      method: 'GET',
      path: '/support/tickets',
      accountKey: normalizedKey,
      baseUrlOverride: baseUrlOverride,
      httpClient: httpClient,
      tokenReader: tokenReader,
    );

    if (response['success'] == false) {
      final msg = response['message']?.toString().trim();
      throw ApiException(
        statusCode: 400,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Unable to load support tickets.',
      );
    }

    final rawData = response['data'];
    final List<dynamic>? list = rawData is List
        ? rawData
        : (rawData is Map
              ? (rawData['tickets'] ??
                        rawData['items'] ??
                        rawData['rows'] ??
                        rawData['data'])
                    as List<dynamic>?
              : null);
    if (list == null) return const <SupportTicket>[];

    final tickets = list
        .whereType<Map>()
        .map(
          (row) => SupportTicket.fromJson(
            row is Map<String, dynamic> ? row : Map<String, dynamic>.from(row),
          ),
        )
        .toList();

    tickets.sort((a, b) {
      final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return bDate.compareTo(aDate);
    });
    return tickets;
  }

  Future<SupportTicket> createTicket({
    required String accountKey,
    required String subject,
    required String description,
    required String priority,
  }) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Sign in to lodge a support ticket.',
      );
    }

    final response = await ApiClient.requestCliksJson(
      method: 'POST',
      path: '/support/tickets',
      accountKey: normalizedKey,
      baseUrlOverride: baseUrlOverride,
      httpClient: httpClient,
      tokenReader: tokenReader,
      body: {
        'subject': subject.trim(),
        'description': description.trim(),
        'priority': priority.trim().toUpperCase(),
      },
    );

    if (response['success'] == false) {
      final msg = response['message']?.toString().trim();
      throw ApiException(
        statusCode: 400,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Unable to create support ticket.',
      );
    }

    final rawData = response['data'];
    if (rawData is Map) {
      return SupportTicket.fromJson(
        rawData is Map<String, dynamic>
            ? rawData
            : Map<String, dynamic>.from(rawData),
      );
    }

    return SupportTicket(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      subject: subject.trim(),
      description: description.trim(),
      status: 'OPEN',
      priority: priority.trim().toUpperCase(),
      createdAt: DateTime.now(),
    );
  }
}

@immutable
class SupportTicketsState {
  final bool isLoading;
  final bool isSubmitting;
  final List<SupportTicket> tickets;
  final String? errorMessage;

  const SupportTicketsState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.tickets = const <SupportTicket>[],
    this.errorMessage,
  });

  SupportTicketsState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    List<SupportTicket>? tickets,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SupportTicketsState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      tickets: tickets ?? this.tickets,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class SupportTicketsNotifier extends StateNotifier<SupportTicketsState> {
  final SupportTicketsRepository _repository;
  final String _accountKey;

  SupportTicketsNotifier({
    required SupportTicketsRepository repository,
    required String accountKey,
  }) : _repository = repository,
       _accountKey = accountKey,
       super(const SupportTicketsState(isLoading: true)) {
    refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final fetched = await _repository.listTickets(accountKey: _accountKey);
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        tickets: fetched,
        clearError: true,
      );
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: e is ApiException
            ? e.message
            : 'Unable to load support tickets.',
      );
    }
  }

  Future<SupportTicket> createTicket({
    required String subject,
    required String description,
    required String priority,
  }) async {
    if (state.isSubmitting) {
      throw const ApiException(
        statusCode: 409,
        message: 'Ticket submission already in progress.',
      );
    }
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final created = await _repository.createTicket(
        accountKey: _accountKey,
        subject: subject,
        description: description,
        priority: priority,
      );
      if (!mounted) return created;
      var updated = <SupportTicket>[created, ...state.tickets];
      try {
        final fetched = await _repository.listTickets(accountKey: _accountKey);
        if (fetched.isNotEmpty) {
          updated = fetched.any((t) => t.id == created.id)
              ? fetched
              : <SupportTicket>[created, ...fetched];
        }
      } catch (_) {}
      if (!mounted) return created;
      state = state.copyWith(
        isSubmitting: false,
        tickets: updated,
        clearError: true,
      );
      return created;
    } catch (e) {
      if (mounted) {
        state = state.copyWith(isSubmitting: false);
      }
      rethrow;
    }
  }
}

final supportTicketsRepositoryProvider = Provider<SupportTicketsRepository>((
  ref,
) {
  return const SupportTicketsRepository();
});

final supportTicketsProvider = StateNotifierProvider.autoDispose
    .family<SupportTicketsNotifier, SupportTicketsState, String>((
      ref,
      accountKey,
    ) {
      final repo = ref.watch(supportTicketsRepositoryProvider);
      return SupportTicketsNotifier(repository: repo, accountKey: accountKey);
    });
