import 'package:flutter/foundation.dart';

/// Coordinates top-level navigation tabs and cross-tab map focus handoffs.
class HomeViewModel extends ChangeNotifier {
  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  String? _pendingMapTrailId;
  String? get pendingMapTrailId => _pendingMapTrailId;

  String? _pendingMapDestinationId;
  String? get pendingMapDestinationId => _pendingMapDestinationId;

  void selectTab(int index) {
    if (_selectedTabIndex == index) return;
    _selectedTabIndex = index;
    notifyListeners();
  }

  /// Opens the Map tab (index 2) focused on a specific hiking trail.
  void openTrailOnMap(String trailId) {
    _pendingMapTrailId = trailId;
    _pendingMapDestinationId = null;
    _selectedTabIndex = 2;
    notifyListeners();
  }

  /// Opens the Map tab (index 2) focused on a specific destination.
  void openDestinationOnMap(String destinationId) {
    _pendingMapDestinationId = destinationId;
    _pendingMapTrailId = null;
    _selectedTabIndex = 2;
    notifyListeners();
  }

  void clearPendingMapFocus() {
    _pendingMapTrailId = null;
    _pendingMapDestinationId = null;
  }
}
