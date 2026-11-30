import 'package:flutter/foundation.dart';

import '../../../../data/repositories/destination_repository.dart';
import '../../../../data/repositories/trail_repository.dart';
import '../../../../domain/models/destination.dart';
import '../../../../domain/models/trail.dart';

class DestinationsViewModel extends ChangeNotifier {
  DestinationsViewModel({
    required this._destinationRepository,
    required this._trailRepository,
  });

  final DestinationRepository _destinationRepository;
  final TrailRepository _trailRepository;

  DestinationCategory? _selectedCategory;
  DestinationCategory? get selectedCategory => _selectedCategory;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  final Set<String> _savedIds = <String>{};

  List<Destination> get allDestinations =>
      _destinationRepository.getDestinations();

  List<Destination> get filteredDestinations {
    final q = _searchQuery.trim().toLowerCase();
    return allDestinations.where((d) {
      if (_selectedCategory != null && d.category != _selectedCategory) {
        return false;
      }
      if (q.isNotEmpty) {
        final haystack =
            '${d.name} ${d.province} ${d.tagline} ${d.category.label}'
                .toLowerCase();
        if (!haystack.contains(q)) return false;
      }
      return true;
    }).toList();
  }

  void setCategoryFilter(DestinationCategory? category) {
    _selectedCategory = _selectedCategory == category ? null : category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  bool isSaved(String id) => _savedIds.contains(id);

  void toggleSaved(String id) {
    if (_savedIds.contains(id)) {
      _savedIds.remove(id);
    } else {
      _savedIds.add(id);
    }
    notifyListeners();
  }

  List<Trail> getNearbyTrails(Destination destination) {
    return _trailRepository.getTrailsByIds(destination.nearbyTrailIds);
  }
}
