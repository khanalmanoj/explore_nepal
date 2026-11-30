import 'package:flutter/foundation.dart';

import '../../../../data/repositories/trail_repository.dart';
import '../../../../domain/models/trail.dart';
import '../../../../domain/models/trail_recommendation.dart';

class TrailsViewModel extends ChangeNotifier {
  TrailsViewModel({required this._trailRepository}) {
    _recomputeFinder();
  }

  final TrailRepository _trailRepository;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  TrailDifficulty? _selectedDifficulty;
  TrailDifficulty? get selectedDifficulty => _selectedDifficulty;

  NepalRegion? _selectedRegion;
  NepalRegion? get selectedRegion => _selectedRegion;

  final Set<String> _savedTrailIds = <String>{};
  Set<String> get savedTrailIds => Set.unmodifiable(_savedTrailIds);

  // Trail Finder Quiz state
  int _finderDays = 7;
  int get finderDays => _finderDays;

  FitnessLevel _finderFitness = FitnessLevel.moderate;
  FitnessLevel get finderFitness => _finderFitness;

  int _finderMaxAltitude = 4500;
  int get finderMaxAltitude => _finderMaxAltitude;

  TravelMonth _finderMonth = TravelMonth.oct;
  TravelMonth get finderMonth => _finderMonth;

  TrailVibe? _finderVibe;
  TrailVibe? get finderVibe => _finderVibe;

  List<TrailRecommendation> _recommendations = const [];
  List<TrailRecommendation> get recommendations => _recommendations;

  List<Trail> get allTrails => _trailRepository.getTrails();

  List<Trail> get filteredTrails {
    final query = _searchQuery.trim().toLowerCase();
    return allTrails.where((trail) {
      if (_selectedDifficulty != null &&
          trail.difficulty != _selectedDifficulty) {
        return false;
      }
      if (_selectedRegion != null && trail.region != _selectedRegion) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack =
            '${trail.name} ${trail.region.label} ${trail.tagline} ${trail.startHub}'
                .toLowerCase();
        if (!haystack.contains(query)) return false;
      }
      return true;
    }).toList();
  }

  bool isSaved(String trailId) => _savedTrailIds.contains(trailId);

  void toggleSaved(String trailId) {
    if (_savedTrailIds.contains(trailId)) {
      _savedTrailIds.remove(trailId);
    } else {
      _savedTrailIds.add(trailId);
    }
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setDifficultyFilter(TrailDifficulty? difficulty) {
    _selectedDifficulty =
        _selectedDifficulty == difficulty ? null : difficulty;
    notifyListeners();
  }

  void setRegionFilter(NepalRegion? region) {
    _selectedRegion = _selectedRegion == region ? null : region;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedDifficulty = null;
    _selectedRegion = null;
    notifyListeners();
  }

  void updateFinderDays(int days) {
    _finderDays = days.clamp(2, 18);
    _recomputeFinder();
  }

  void updateFinderFitness(FitnessLevel fitness) {
    _finderFitness = fitness;
    _recomputeFinder();
  }

  void updateFinderMaxAltitude(int altitudeMeters) {
    _finderMaxAltitude = altitudeMeters;
    _recomputeFinder();
  }

  void updateFinderMonth(TravelMonth month) {
    _finderMonth = month;
    _recomputeFinder();
  }

  void updateFinderVibe(TrailVibe? vibe) {
    _finderVibe = _finderVibe == vibe ? null : vibe;
    _recomputeFinder();
  }

  void _recomputeFinder() {
    _recommendations = _trailRepository.recommendTrails(
      TrailFinderCriteria(
        availableDays: _finderDays,
        fitnessLevel: _finderFitness,
        maxComfortableAltitude: _finderMaxAltitude,
        travelMonth: _finderMonth,
        preferredVibe: _finderVibe,
      ),
    );
    notifyListeners();
  }
}
