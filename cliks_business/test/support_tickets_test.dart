import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/features/help/providers/support_tickets_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  setUp(() {
    ApiClient.setCliksPaymentsBaseUrl('https://api.cliksbusiness.com/api/v1');
    addTearDown(() => ApiClient.setCliksPaymentsBaseUrl(null));
  });

  test(
    'SupportTicketsRepository creates and lists tickets with live /support/tickets payload and response',
    () async {
      Map<String, dynamic>? capturedBody;
      final client = MockClient((request) async {
        expect(request.url.path, '/api/v1/support/tickets');
        if (request.method == 'POST') {
          capturedBody = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'id': 2,
                'user_id': 61,
                'subject': 'tax  colomns is  working',
                'description': 'gvuhvujhb',
                'status': 'OPEN',
                'priority': 'MEDIUM',
                'agent_id': null,
                'admin_note': null,
                'resolution_notes': null,
                'created_at': '2026-12-28T09:27:07.972Z',
                'updated_at': '2026-12-28T09:27:07.972Z',
              },
              'message': 'Support ticket created successfully.',
            }),
            201,
          );
        }
        return http.Response(
          jsonEncode({
            'success': true,
            'data': [
              {
                'id': 2,
                'user_id': 61,
                'subject': 'tax  colomns is  working',
                'description': 'gvuhvujhb',
                'status': 'OPEN',
                'priority': 'MEDIUM',
                'agent_id': null,
                'admin_note': null,
                'resolution_notes': null,
                'created_at': '2026-12-28T09:27:07.972Z',
                'updated_at': '2026-12-28T09:27:07.972Z',
              },
            ],
          }),
          200,
        );
      });
      addTearDown(client.close);

      final repo = SupportTicketsRepository(
        httpClient: client,
        tokenReader: () async => 'test-token',
      );

      final created = await repo.createTicket(
        accountKey: 'user@bnxmail.com',
        subject: 'tax  colomns is  working',
        description: 'gvuhvujhb',
        priority: 'MEDIUM',
      );

      expect(capturedBody, {
        'subject': 'tax  colomns is  working',
        'description': 'gvuhvujhb',
        'priority': 'MEDIUM',
      });
      expect(created.id, '2');
      expect(created.subject, 'tax  colomns is  working');
      expect(created.description, 'gvuhvujhb');
      expect(created.status, 'OPEN');
      expect(created.priority, 'MEDIUM');
      expect(created.agentId, isNull);

      final listed = await repo.listTickets(accountKey: 'user@bnxmail.com');
      expect(listed.length, 1);
      expect(listed.first.id, '2');
      expect(listed.first.status, 'OPEN');
    },
  );
}
