import 'package:flutter/foundation.dart';

import '../../../../data/repositories/safety_repository.dart';
import '../../../../domain/models/safety_info.dart';

class SafetyViewModel extends ChangeNotifier {
  SafetyViewModel({required this._safetyRepository}) {
    _selectedMonthNumber = DateTime.now().month;
  }

  final SafetyRepository _safetyRepository;

  late int _selectedMonthNumber;
  int get selectedMonthNumber => _selectedMonthNumber;

  final Map<String, int> _lakeLouiseScores = <String, int>{
    'headache': 0,
    'gi': 0,
    'fatigue': 0,
    'dizziness': 0,
  };

  final Set<String> _checkedPackingIds = <String>{};

  List<SeasonMonthInfo> get seasons => _safetyRepository.getSeasonCalendar();
  List<EmergencyContact> get emergencyContacts =>
      _safetyRepository.getEmergencyContacts();
  List<AmsGuideline> get amsGuidelines => _safetyRepository.getAmsGuidelines();
  List<LakeLouiseSymptom> get lakeLouiseSymptoms =>
      _safetyRepository.getLakeLouiseSymptoms();
  List<PackingItem> get packingItems => _safetyRepository.getPackingChecklist();

  SeasonMonthInfo get selectedMonthInfo => seasons.firstWhere(
        (m) => m.monthNumber == _selectedMonthNumber,
        orElse: () => seasons.first,
      );

  int scoreForSymptom(String id) => _lakeLouiseScores[id] ?? 0;

  int get totalLakeLouiseScore =>
      _lakeLouiseScores.values.fold(0, (sum, value) => sum + value);

  /// 2018 Lake Louise AMS definition: Headache >= 1 AND total score >= 3
  /// (and severe >= 6).
  String get amsAssessmentLabel {
    final headache = _lakeLouiseScores['headache'] ?? 0;
    final total = totalLakeLouiseScore;
    if (total == 0) return 'No symptoms reported';
    if (headache >= 1 && total >= 6) {
      return 'Moderate–Severe AMS (Score $total): Stop ascending & descend immediately if worsening';
    }
    if (headache >= 1 && total >= 3) {
      return 'Mild AMS Likely (Score $total): Rest at current altitude, hydrate, do NOT ascend';
    }
    return 'Low AMS likelihood (Score $total): Monitor closely & hydrate well';
  }

  bool get isHighAmsAlert {
    final headache = _lakeLouiseScores['headache'] ?? 0;
    return headache >= 1 && totalLakeLouiseScore >= 3;
  }

  bool isPacked(String id) => _checkedPackingIds.contains(id);

  int get packedCount => _checkedPackingIds.length;

  void selectMonth(int monthNumber) {
    _selectedMonthNumber = monthNumber.clamp(1, 12);
    notifyListeners();
  }

  void setSymptomScore(String symptomId, int score) {
    _lakeLouiseScores[symptomId] = score.clamp(0, 3);
    notifyListeners();
  }

  void resetAmsCheck() {
    _lakeLouiseScores.updateAll((_, _) => 0);
    notifyListeners();
  }

  void togglePackingItem(String id) {
    if (_checkedPackingIds.contains(id)) {
      _checkedPackingIds.remove(id);
    } else {
      _checkedPackingIds.add(id);
    }
    notifyListeners();
  }
}
