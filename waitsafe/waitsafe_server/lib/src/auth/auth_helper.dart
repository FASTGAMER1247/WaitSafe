import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Helper for resolving the authenticated WaitSafe [User] from a [Session].
class AuthHelper {
  /// Returns the [User] for the current authenticated session, or throws if
  /// unauthenticated. Creates the [User] row on first access.
  static Future<User> requireUser(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required.');
    }

    final authUserId = authInfo.userIdentifier.toString();
    final existing = await User.db.findFirstRow(
      session,
      where: (u) => u.authUserId.equals(authUserId),
    );
    if (existing != null) {
      return existing;
    }

    return await User.db.insertRow(
      session,
      User(
        authUserId: authUserId,
        name: 'WaitSafe User',
        email: '',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
