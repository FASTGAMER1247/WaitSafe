import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ContactEndpoint', (sessionBuilder, endpoints) {
    final userASession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'user-a-uuid',
        {},
      ),
    );
    final userBSession = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'user-b-uuid',
        {},
      ),
    );

    test('rejects unauthenticated access', () async {
      await expectLater(
        () => endpoints.contact.list(sessionBuilder),
        throwsException,
      );
      await expectLater(
        () => endpoints.contact.add(sessionBuilder, 'Alice', 'alice@example.com'),
        throwsException,
      );
      await expectLater(
        () => endpoints.contact.remove(sessionBuilder, 1),
        throwsException,
      );
    });

    test('rejects invalid email and normalizes valid email', () async {
      await expectLater(
        () => endpoints.contact.add(userASession, 'Bob', 'not-an-email'),
        throwsArgumentError,
      );

      final added = await endpoints.contact.add(
        userASession,
        '  Alice  ',
        '  ALICE@Example.COM  ',
      );
      expect(added.name, 'Alice');
      expect(added.email, 'alice@example.com');
    });

    test('user A cannot list or delete user B contacts', () async {
      final bContact = await endpoints.contact.add(
        userBSession,
        'Bob',
        'bob@example.com',
      );

      final aList = await endpoints.contact.list(userASession);
      expect(aList.where((c) => c.id == bContact.id), isEmpty);

      await expectLater(
        () => endpoints.contact.remove(userASession, bContact.id!),
        throwsException,
      );
    });
  });
}
