import 'package:explore_nepal/data/repositories/destination_repository.dart';
import 'package:explore_nepal/data/repositories/safety_repository.dart';
import 'package:explore_nepal/data/repositories/trail_repository.dart';
import 'package:explore_nepal/data/services/nepal_catalog_service.dart';
import 'package:explore_nepal/domain/models/trail.dart';
import 'package:explore_nepal/domain/models/trail_recommendation.dart';
import 'package:explore_nepal/main.dart';
import 'package:explore_nepal/ui/features/safety/view_models/safety_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const catalog = NepalCatalogService();

  group('TrailRepository recommendation engine', () {
    test('ranks short low-altitude beginner trails highest for 4-day beginner',
        () {
      final repo = TrailRepository(catalogService: catalog);
      final recs = repo.recommendTrails(
        const TrailFinderCriteria(
          availableDays: 4,
          fitnessLevel: FitnessLevel.beginner,
          maxComfortableAltitude: 3500,
          travelMonth: TravelMonth.oct,
          preferredVibe: TrailVibe.shortPanoramic,
        ),
      );

      expect(recs, isNotEmpty);
      final topTwoIds = recs.take(2).map((r) => r.trail.id).toSet();
      expect(
        topTwoIds.contains('poon_hill') ||
            topTwoIds.contains('shivapuri_chisapani'),
        isTrue,
      );
      expect(recs.first.matchScore, greaterThan(recs.last.matchScore));
    });

    test('ranks Everest or Annapurna Circuit high for 14-day experienced trekker',
        () {
      final repo = TrailRepository(catalogService: catalog);
      final recs = repo.recommendTrails(
        const TrailFinderCriteria(
          availableDays: 14,
          fitnessLevel: FitnessLevel.experienced,
          maxComfortableAltitude: 5600,
          travelMonth: TravelMonth.oct,
          preferredVibe: TrailVibe.highPassChallenge,
        ),
      );

      final topThreeIds = recs.take(3).map((r) => r.trail.id).toSet();
      expect(
        topThreeIds.intersection({'ebc', 'annapurna_circuit', 'manaslu'}),
        isNotEmpty,
      );
    });
  });

  group('SafetyViewModel Lake Louise AMS check', () {
    test('flags AMS alert when headache >= 1 and total score >= 3', () {
      final safetyRepo = SafetyRepository(catalogService: catalog);
      final vm = SafetyViewModel(safetyRepository: safetyRepo);

      expect(vm.isHighAmsAlert, isFalse);

      vm.setSymptomScore('headache', 1);
      vm.setSymptomScore('fatigue', 2);
      expect(vm.totalLakeLouiseScore, 3);
      expect(vm.isHighAmsAlert, isTrue);

      vm.resetAmsCheck();
      expect(vm.totalLakeLouiseScore, 0);
      expect(vm.isHighAmsAlert, isFalse);
    });
  });

  group('ExploreNepalApp widget tests', () {
    Widget buildTestApp() {
      return ExploreNepalApp(
        trailRepository: TrailRepository(catalogService: catalog),
        destinationRepository: DestinationRepository(catalogService: catalog),
        safetyRepository: SafetyRepository(catalogService: catalog),
        useInteractiveMapFallback: true,
      );
    }

    testWidgets('navigates across Trails, Places, Map, and Safety tabs',
        (tester) async {
      await tester.pumpWidget(buildTestApp());

      expect(find.text('Explore Nepal · Trails'), findsOneWidget);
      expect(find.text('Everest Base Camp (EBC)'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Places'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Nepal Destinations'), findsOneWidget);
      expect(find.text('Kathmandu Valley'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Map'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Interactive Map & Elevation'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Safety'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Safety, Seasons & SOS'), findsOneWidget);
      expect(find.text('Nepal Tourist Police'), findsOneWidget);
    });

    testWidgets('opens Trail Finder wizard and filters trails by search',
        (tester) async {
      await tester.pumpWidget(buildTestApp());

      await tester.enterText(find.byType(TextField), 'Langtang');
      await tester.pump();
      expect(find.text('Langtang Valley & Kyanjin Ri'), findsOneWidget);
      expect(find.text('Everest Base Camp (EBC)'), findsNothing);

      await tester.tap(find.text('Not sure which trail to choose?'));
      await tester.pumpAndSettle();
      expect(find.text('Which Trail Should I Choose?'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.textContaining('Top Trail Matches'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.textContaining('Top Trail Matches'), findsOneWidget);
    });
  });
}
