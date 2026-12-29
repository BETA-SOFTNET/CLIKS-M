import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/features/people/models/people_models.dart';
import 'package:clicks_business_frontend/features/people/repositories/people_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  setUp(() {
    ApiClient.setCliksPaymentsBaseUrl('https://api.cliksbusiness.com/api/v1');
    addTearDown(() => ApiClient.setCliksPaymentsBaseUrl(null));
  });

  test(
    'PeopleRepository.saveMemberNote sends POST /people/groups/:g/members/:m/private-note with amount and notes',
    () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode({
            'success': true,
            'data': {
              'id': 7,
              'group_id': 26,
              'member_id': 52,
              'amount': 5000,
              'notes': 'raccc',
              'created_at': '2026-12-28T11:21:20.979Z',
              'updated_at': '2026-12-28T11:21:20.979Z',
            },
            'message': 'Private note saved (only visible to you)',
          }),
          201,
        );
      });
      addTearDown(client.close);

      final repo = PeopleRepository(
        accountKey: 'user@bnxmail.com',
        httpClient: client,
        tokenReader: () async => 'test-token',
      );

      await repo.saveMemberNote(
        groupId: 26,
        memberId: 52,
        amount: 5000,
        notes: 'raccc',
      );

      expect(captured.method, 'POST');
      expect(
        captured.url.path,
        '/api/v1/people/groups/26/members/52/private-note',
      );
      expect(jsonDecode(captured.body), {'amount': 5000, 'notes': 'raccc'});
    },
  );

  test(
    'FinancialGroupMember.fromJson parses structured private_note object',
    () {
      final member = FinancialGroupMember.fromJson({
        'id': 52,
        'name': 'ravinew2004',
        'bnxmail': 'ravinew2004@bnxmail.com',
        'role': 'MANAGER',
        'status': 'pending',
        'private_note': {
          'id': 7,
          'group_id': 26,
          'member_id': 52,
          'amount': 5000,
          'notes': 'raccc',
        },
      });

      expect(member.id, 52);
      expect(member.role, 'MANAGER');
      expect(member.status, 'pending');
      expect(member.privateNoteAmount, 5000.0);
      expect(member.privateNoteText, 'raccc');
    },
  );
}
