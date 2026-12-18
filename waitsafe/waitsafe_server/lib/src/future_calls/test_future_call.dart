import 'package:serverpod/serverpod.dart';

class TestFutureCall extends FutureCall {
  Future<void> logPing(Session session, String message) async {
    session.log(
      '[TestFutureCall] FIRED at ${DateTime.now().toUtc().toIso8601String()}: $message',
    );
  }
}
