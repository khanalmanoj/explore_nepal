import '../../domain/models/trail.dart';
import '../../domain/models/trail_recommendation.dart';
import '../services/nepal_catalog_service.dart';

/// Single source of truth for hiking trails and trail recommendation scoring.
class TrailRepository {
  TrailRepository({required this._catalogService});

  final NepalCatalogService _catalogService;
  List<Trail>? _cachedTrails;

  List<Trail> getTrails() {
    _cachedTrails ??= List.unmodifiable(_catalogService.fetchTrails());
    return _cachedTrails!;
  }

  Trail? getTrailById(String id) {
    for (final trail in getTrails()) {
      if (trail.id == id) return trail;
    }
    return null;
  }

  List<Trail> getTrailsByIds(List<String> ids) {
    final idSet = ids.toSet();
    return getTrails().where((t) => idSet.contains(t.id)).toList();
  }

  /// Scores and ranks trails against a tourist's trip length, fitness,
  /// altitude tolerance, travel month, and preferred trekking vibe.
  List<TrailRecommendation> recommendTrails(TrailFinderCriteria criteria) {
    final recommendations = <TrailRecommendation>[];

    for (final trail in getTrails()) {
      var score = 40;
      final reasons = <String>[];
      String? caution;

      // 1. Duration fit
      if (criteria.availableDays >= trail.minDays &&
          criteria.availableDays <= trail.maxDays) {
        score += 25;
        reasons.add('Fits your ${criteria.availableDays}-day window (${trail.daysLabel})');
      } else if (criteria.availableDays >= trail.minDays) {
        score += 18;
        reasons.add('Easily fits within ${criteria.availableDays} days (${trail.daysLabel})');
      } else if (trail.minDays - criteria.availableDays <= 2) {
        score += 5;
        caution = 'Tight schedule: trail normally takes ${trail.daysLabel}.';
      } else {
        score -= 25;
        caution = 'Needs ${trail.daysLabel}, longer than your ${criteria.availableDays} days.';
      }

      // 2. Fitness vs difficulty
      final fitnessFit = _scoreFitness(criteria.fitnessLevel, trail.difficulty);
      score += fitnessFit.$1;
      if (fitnessFit.$2 != null) reasons.add(fitnessFit.$2!);
      if (fitnessFit.$3 != null) caution ??= fitnessFit.$3;

      // 3. Altitude comfort
      if (trail.maxElevationMeters <= criteria.maxComfortableAltitude) {
        score += 15;
        reasons.add('Max ${trail.maxElevationMeters}m stays within your altitude limit');
      } else {
        score -= 20;
        caution ??=
            'Reaches ${trail.maxElevationMeters}m, above your ${criteria.maxComfortableAltitude}m preference.';
      }

      // 4. Season match
      if (trail.bestMonths.contains(criteria.travelMonth.monthNumber)) {
        score += 12;
        reasons.add('Great trail conditions in ${criteria.travelMonth.fullName}');
      } else if ([6, 7, 8].contains(criteria.travelMonth.monthNumber)) {
        score -= 10;
        caution ??= '${criteria.travelMonth.fullName} is monsoon season — expect rain & clouds.';
      } else {
        caution ??= 'Cold or shoulder season in ${criteria.travelMonth.fullName}.';
      }

      // 5. Vibe preference
      if (criteria.preferredVibe != null &&
          trail.vibes.contains(criteria.preferredVibe)) {
        score += 10;
        reasons.add('Matches "${criteria.preferredVibe!.label}" style');
      }

      recommendations.add(
        TrailRecommendation(
          trail: trail,
          matchScore: score.clamp(5, 99),
          reasons: reasons,
          cautionNote: caution,
        ),
      );
    }

    recommendations.sort((a, b) => b.matchScore.compareTo(a.matchScore));
    return recommendations;
  }

  (int, String?, String?) _scoreFitness(
    FitnessLevel fitness,
    TrailDifficulty difficulty,
  ) {
    return switch ((fitness, difficulty)) {
      (FitnessLevel.beginner, TrailDifficulty.easy) => (
          15,
          'Ideal beginner difficulty',
          null,
        ),
      (FitnessLevel.beginner, TrailDifficulty.moderate) => (
          6,
          'Manageable moderate challenge with steady pacing',
          null,
        ),
      (FitnessLevel.beginner, TrailDifficulty.challenging || TrailDifficulty.strenuous) => (
          -18,
          null,
          'High physical & altitude demand for beginners.',
        ),
      (FitnessLevel.moderate, TrailDifficulty.moderate) => (
          15,
          'Great match for moderate fitness',
          null,
        ),
      (FitnessLevel.moderate, TrailDifficulty.easy) => (
          10,
          'Comfortable relaxed pace',
          null,
        ),
      (FitnessLevel.moderate, TrailDifficulty.challenging) => (
          8,
          'Achievable step-up adventure with proper acclimatization',
          null,
        ),
      (FitnessLevel.moderate, TrailDifficulty.strenuous) => (
          -6,
          null,
          'Strenuous high-pass crossings require pre-trek conditioning.',
        ),
      (FitnessLevel.experienced, TrailDifficulty.challenging || TrailDifficulty.strenuous) => (
          15,
          'Built for experienced high-altitude trekkers',
          null,
        ),
      (FitnessLevel.experienced, _) => (
          8,
          'Breezy scenic pace for your fitness level',
          null,
        ),
    };
  }
}
