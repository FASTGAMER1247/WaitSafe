import 'package:test/test.dart';
import 'package:waitsafe_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Journey model', (sessionBuilder, endpoints) {
    test('inserts and reads a Journey', () async {
      final session = sessionBuilder.build();
      final now = DateTime.now().toUtc();
      final journey = Journey(
        userId: 1,
        destination: 'Central Station',
        state: JourneyState.PLANNED,
        etaAt: now.add(const Duration(minutes: 30)),
        checkInIntervalSeconds: 300,
        gracePeriodSeconds: 60,
        nextDeadlineAt: null,
        demoMode: false,
        startedAt: null,
        endedAt: null,
        createdAt: now,
        updatedAt: now,
      );

      final inserted = await Journey.db.insertRow(session, journey);
      expect(inserted.id, isNotNull);

      final fetched = await Journey.db.findById(session, inserted.id!);
      expect(fetched, isNotNull);
      expect(fetched!.destination, 'Central Station');
      expect(fetched.state, JourneyState.PLANNED);
    });
  });
}
