import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';

class PingEndpoint extends Endpoint {
  Future<String> ping(Session session) async {
    return 'pong from WaitSafe server';
  }

  Future<String> scheduleFutureCallTest(Session session) async {
    final scheduledFor = DateTime.now().toUtc().add(const Duration(seconds: 30));
    await session.serverpod.futureCalls
        .callWithDelay(const Duration(seconds: 30))
        .test
        .logPing('hello from FutureCall');
    return 'Scheduled TestFutureCall for ${scheduledFor.toIso8601String()}';
  }
}
