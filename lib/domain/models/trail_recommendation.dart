import 'trail.dart';

enum FitnessLevel {
  beginner('Beginner', 'Walk 3–5 hrs/day, little prior trekking'),
  moderate('Moderate', 'Active hiker, comfortable with 5–7 hrs/day'),
  experienced('Experienced', 'Strong endurance, multi-day high altitude');

  const FitnessLevel(this.label, this.subtitle);
  final String label;
  final String subtitle;
}

enum TravelMonth {
  jan(1, 'Jan', 'January'),
  feb(2, 'Feb', 'February'),
  mar(3, 'Mar', 'March'),
  apr(4, 'Apr', 'April'),
  may(5, 'May', 'May'),
  jun(6, 'Jun', 'June'),
  jul(7, 'Jul', 'July'),
  aug(8, 'Aug', 'August'),
  sep(9, 'Sep', 'September'),
  oct(10, 'Oct', 'October'),
  nov(11, 'Nov', 'November'),
  dec(12, 'Dec', 'December');

  const TravelMonth(this.monthNumber, this.shortName, this.fullName);
  final int monthNumber;
  final String shortName;
  final String fullName;
}

class TrailFinderCriteria {
  const TrailFinderCriteria({
    required this.availableDays,
    required this.fitnessLevel,
    required this.maxComfortableAltitude,
    required this.travelMonth,
    this.preferredVibe,
  });

  final int availableDays;
  final FitnessLevel fitnessLevel;
  final int maxComfortableAltitude;
  final TravelMonth travelMonth;
  final TrailVibe? preferredVibe;
}

class TrailRecommendation {
  const TrailRecommendation({
    required this.trail,
    required this.matchScore,
    required this.reasons,
    this.cautionNote,
  });

  final Trail trail;
  final int matchScore;
  final List<String> reasons;
  final String? cautionNote;
}
