import '../../domain/models/safety_info.dart';
import '../services/nepal_catalog_service.dart';

class SafetyRepository {
  SafetyRepository({required this._catalogService});

  final NepalCatalogService _catalogService;

  List<SeasonMonthInfo> getSeasonCalendar() =>
      List.unmodifiable(_catalogService.fetchSeasonCalendar());

  List<EmergencyContact> getEmergencyContacts() =>
      List.unmodifiable(_catalogService.fetchEmergencyContacts());

  List<AmsGuideline> getAmsGuidelines() =>
      List.unmodifiable(_catalogService.fetchAmsGuidelines());

  List<LakeLouiseSymptom> getLakeLouiseSymptoms() =>
      List.unmodifiable(_catalogService.fetchLakeLouiseSymptoms());

  List<PackingItem> getPackingChecklist() =>
      List.unmodifiable(_catalogService.fetchPackingChecklist());
}
