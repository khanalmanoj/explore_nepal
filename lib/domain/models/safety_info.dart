enum SeasonRating {
  peak('Peak', 'Clear skies, crisp visibility, ideal temperatures'),
  good('Good', 'Pleasant conditions with occasional haze or cold'),
  fair('Fair', 'Off-peak: colder passes or localized afternoon clouds'),
  monsoon('Monsoon', 'Heavy rain, leeches, clouds — prefer rain-shadow regions');

  const SeasonRating(this.label, this.summary);
  final String label;
  final String summary;
}

class SeasonMonthInfo {
  const SeasonMonthInfo({
    required this.monthNumber,
    required this.shortName,
    required this.fullName,
    required this.himalayaRating,
    required this.citiesAndJungleRating,
    required this.rainShadowRating,
    required this.temperatureRange,
    required this.visibilityNote,
  });

  final int monthNumber;
  final String shortName;
  final String fullName;
  final SeasonRating himalayaRating;
  final SeasonRating citiesAndJungleRating;
  final SeasonRating rainShadowRating;
  final String temperatureRange;
  final String visibilityNote;
}

class EmergencyContact {
  const EmergencyContact({
    required this.id,
    required this.title,
    required this.phone,
    required this.subtitle,
    required this.availability,
    required this.isUrgentSos,
  });

  final String id;
  final String title;
  final String phone;
  final String subtitle;
  final String availability;
  final bool isUrgentSos;
}

class AmsGuideline {
  const AmsGuideline({
    required this.title,
    required this.description,
    required this.severity,
  });

  final String title;
  final String description;
  final String severity; // 'Rule', 'Mild AMS', 'Emergency (HAPE/HACE)'
}

class LakeLouiseSymptom {
  const LakeLouiseSymptom({
    required this.id,
    required this.title,
    required this.options,
  });

  final String id;
  final String title;
  final List<String> options; // Index 0..3 equals score 0..3
}

class PackingItem {
  const PackingItem({
    required this.id,
    required this.name,
    required this.category,
    required this.isEssential,
  });

  final String id;
  final String name;
  final String category;
  final bool isEssential;
}
