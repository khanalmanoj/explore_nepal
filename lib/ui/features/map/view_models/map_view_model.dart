import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../data/repositories/destination_repository.dart';
import '../../../../data/repositories/trail_repository.dart';
import '../../../../domain/models/destination.dart';
import '../../../../domain/models/trail.dart';

class MapViewModel extends ChangeNotifier {
  MapViewModel({
    required this._trailRepository,
    required this._destinationRepository,
    this.useInteractiveFallbackByDefault = false,
  }) : _useTopoFallback = useInteractiveFallbackByDefault {
    final all = _trailRepository.getTrails();
    if (all.isNotEmpty) {
      _selectedTrail = all.first;
    }
  }

  final TrailRepository _trailRepository;
  final DestinationRepository _destinationRepository;

  /// Allows running interactive topographic preview in widget tests or when
  /// Google Maps API key is not yet configured.
  final bool useInteractiveFallbackByDefault;

  bool _useTopoFallback;
  bool get useTopoFallback => _useTopoFallback;

  MapType _mapType = MapType.terrain;
  MapType get mapType => _mapType;

  bool _showTrails = true;
  bool get showTrails => _showTrails;

  bool _showDestinations = true;
  bool get showDestinations => _showDestinations;

  Trail? _selectedTrail;
  Trail? get selectedTrail => _selectedTrail;

  Destination? _selectedDestination;
  Destination? get selectedDestination => _selectedDestination;

  int _selectedWaypointIndex = 0;
  int get selectedWaypointIndex => _selectedWaypointIndex;

  List<Trail> get trails => _trailRepository.getTrails();
  List<Destination> get destinations => _destinationRepository.getDestinations();

  TrailWaypoint? get selectedWaypoint {
    final trail = _selectedTrail;
    if (trail == null || trail.waypoints.isEmpty) return null;
    final idx = _selectedWaypointIndex.clamp(0, trail.waypoints.length - 1);
    return trail.waypoints[idx];
  }

  GeoPoint get focusPoint {
    if (_selectedDestination != null) {
      return _selectedDestination!.location;
    }
    if (selectedWaypoint != null) {
      return selectedWaypoint!.location;
    }
    return const GeoPoint(28.2096, 84.4055); // Central Nepal
  }

  void toggleTopoFallback() {
    _useTopoFallback = !_useTopoFallback;
    notifyListeners();
  }

  void setMapType(MapType type) {
    _mapType = type;
    notifyListeners();
  }

  void toggleShowTrails() {
    _showTrails = !_showTrails;
    notifyListeners();
  }

  void toggleShowDestinations() {
    _showDestinations = !_showDestinations;
    notifyListeners();
  }

  void selectTrailById(String trailId) {
    final trail = _trailRepository.getTrailById(trailId);
    if (trail == null) return;
    _selectedTrail = trail;
    _selectedDestination = null;
    _selectedWaypointIndex = 0;
    _showTrails = true;
    notifyListeners();
  }

  void selectDestinationById(String destinationId) {
    final destination = _destinationRepository.getDestinationById(destinationId);
    if (destination == null) return;
    _selectedDestination = destination;
    _selectedTrail = null;
    _showDestinations = true;
    notifyListeners();
  }

  void selectWaypoint(int index) {
    final trail = _selectedTrail;
    if (trail == null || trail.waypoints.isEmpty) return;
    _selectedWaypointIndex = index.clamp(0, trail.waypoints.length - 1);
    notifyListeners();
  }
}
