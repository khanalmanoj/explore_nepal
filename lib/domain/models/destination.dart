import 'trail.dart';

enum DestinationCategory {
  heritage('UNESCO & Heritage'),
  nature('Wildlife & Nature'),
  adventure('Lakes & Adventure'),
  spiritual('Spiritual & Peace'),
  mountainView('Mountain Panorama');

  const DestinationCategory(this.label);
  final String label;
}

class DestinationHighlight {
  const DestinationHighlight({
    required this.name,
    required this.description,
  });

  final String name;
  final String description;
}

class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.province,
    required this.tagline,
    required this.description,
    required this.category,
    required this.elevationMeters,
    required this.location,
    required this.bestMonthsLabel,
    required this.bestMonths,
    required this.recommendedDays,
    required this.gettingThere,
    required this.highlights,
    required this.nearbyTrailIds,
    required this.localTip,
  });

  final String id;
  final String name;
  final String province;
  final String tagline;
  final String description;
  final DestinationCategory category;
  final int elevationMeters;
  final GeoPoint location;
  final String bestMonthsLabel;
  final List<int> bestMonths;
  final String recommendedDays;
  final String gettingThere;
  final List<DestinationHighlight> highlights;
  final List<String> nearbyTrailIds;
  final String localTip;
}
