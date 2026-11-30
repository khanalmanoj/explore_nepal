import 'dart:math' as math;

/// Geographic coordinate in decimal degrees.
class GeoPoint {
  const GeoPoint(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  /// Approximate straight-line distance in kilometers using the Haversine formula.
  double distanceKmTo(GeoPoint other) {
    const earthRadiusKm = 6371.0;
    final dLat = _toRadians(other.latitude - latitude);
    final dLon = _toRadians(other.longitude - longitude);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(latitude)) *
            math.cos(_toRadians(other.latitude)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusKm * c;
  }

  static double _toRadians(double deg) => deg * math.pi / 180.0;
}

enum TrailDifficulty {
  easy('Easy', 'Gentle paths, lower altitude, great for first-timers'),
  moderate('Moderate', 'Steady climbs, 5–7 hrs/day, moderate altitude'),
  challenging('Challenging', 'High altitude above 4,500m, long trekking days'),
  strenuous('Strenuous', 'High mountain passes >5,000m, endurance required');

  const TrailDifficulty(this.label, this.summary);
  final String label;
  final String summary;
}

enum NepalRegion {
  everest('Everest (Khumbu)'),
  annapurna('Annapurna'),
  langtang('Langtang'),
  manaslu('Manaslu'),
  kathmanduValley('Kathmandu Rim');

  const NepalRegion(this.label);
  final String label;
}

enum TrailVibe {
  shortPanoramic('Short & Panoramic'),
  classicTeaHouse('Classic Tea-House'),
  culturalScenic('Cultural & Scenic'),
  quietOffBeat('Quiet & Off-Beat'),
  highPassChallenge('High-Pass Challenge');

  const TrailVibe(this.label);
  final String label;
}

class TrailWaypoint {
  const TrailWaypoint({
    required this.day,
    required this.name,
    required this.elevationMeters,
    required this.distanceKmFromStart,
    required this.location,
    required this.summary,
    this.isAcclimatizationStop = false,
    this.hasTeaHouse = true,
    this.hasHealthPost = false,
  });

  final int day;
  final String name;
  final int elevationMeters;
  final double distanceKmFromStart;
  final GeoPoint location;
  final String summary;
  final bool isAcclimatizationStop;
  final bool hasTeaHouse;
  final bool hasHealthPost;
}

class Trail {
  const Trail({
    required this.id,
    required this.name,
    required this.region,
    required this.tagline,
    required this.description,
    required this.difficulty,
    required this.vibes,
    required this.minDays,
    required this.maxDays,
    required this.distanceKm,
    required this.startElevationMeters,
    required this.maxElevationMeters,
    required this.bestSeasons,
    required this.bestMonths,
    required this.permits,
    required this.guideNote,
    required this.estimatedDailyBudgetUsd,
    required this.startHub,
    required this.altitudeRiskNote,
    required this.highlights,
    required this.waypoints,
  });

  final String id;
  final String name;
  final NepalRegion region;
  final String tagline;
  final String description;
  final TrailDifficulty difficulty;
  final List<TrailVibe> vibes;
  final int minDays;
  final int maxDays;
  final double distanceKm;
  final int startElevationMeters;
  final int maxElevationMeters;
  final List<String> bestSeasons;
  final List<int> bestMonths; // 1 = Jan .. 12 = Dec
  final List<String> permits;
  final String guideNote;
  final String estimatedDailyBudgetUsd;
  final String startHub;
  final String altitudeRiskNote;
  final List<String> highlights;
  final List<TrailWaypoint> waypoints;

  String get daysLabel =>
      minDays == maxDays ? '$minDays days' : '$minDays–$maxDays days';

  bool get hasHighAltitudeRisk => maxElevationMeters >= 3500;
}
