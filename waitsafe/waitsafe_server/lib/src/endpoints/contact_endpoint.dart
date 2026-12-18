import 'package:serverpod/serverpod.dart';

import '../auth/auth_helper.dart';
import '../generated/protocol.dart';

/// Manages [TrustedContact] records for the authenticated user.
class ContactEndpoint extends Endpoint {
  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  /// Adds a trusted contact for the authenticated user.
  Future<TrustedContact> add(
    Session session,
    String name,
    String email, {
    String? phone,
  }) async {
    final user = await AuthHelper.requireUser(session);

    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError('Contact name cannot be empty.');
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (!_emailRegex.hasMatch(normalizedEmail)) {
      throw ArgumentError('Invalid email address.');
    }

    final trimmedPhone = phone?.trim();
    return await TrustedContact.db.insertRow(
      session,
      TrustedContact(
        userId: user.id!,
        name: trimmedName,
        email: normalizedEmail,
        phone: (trimmedPhone == null || trimmedPhone.isEmpty)
            ? null
            : trimmedPhone,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Lists all trusted contacts owned by the authenticated user.
  Future<List<TrustedContact>> list(Session session) async {
    final user = await AuthHelper.requireUser(session);
    return await TrustedContact.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt,
    );
  }

  /// Removes a trusted contact owned by the authenticated user.
  Future<bool> remove(Session session, int contactId) async {
    final user = await AuthHelper.requireUser(session);
    final contact = await TrustedContact.db.findById(session, contactId);
    if (contact == null || contact.userId != user.id!) {
      throw Exception('Contact not found or access denied.');
    }
    await TrustedContact.db.deleteRow(session, contact);
    return true;
  }
}
