import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../domain/models/trail.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/elevation_chart.dart';
import '../../trails/view_models/trails_view_model.dart';
import '../../trails/views/trail_detail_screen.dart';
import '../view_models/map_view_model.dart';

class ExploreMapScreen extends StatefulWidget {
  const ExploreMapScreen({
    super.key,
    required this.viewModel,
    required this.trailsViewModel,
  });

  final MapViewModel viewModel;
  final TrailsViewModel trailsViewModel;

  @override
  State<ExploreMapScreen> createState() => _ExploreMapScreenState();
}

class _ExploreMapScreenState extends State<ExploreMapScreen> {
  GoogleMapController? _mapController;
  GeoPoint? _lastAnimatedPoint;
  bool _sheetExpanded = false;

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_onMapStateChanged);
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onMapStateChanged);
    _mapController?.dispose();
    super.dispose();
  }

  void _onMapStateChanged() {
    final target = widget.viewModel.focusPoint;
    if (_mapController != null &&
        (_lastAnimatedPoint == null ||
            _lastAnimatedPoint!.latitude != target.latitude ||
            _lastAnimatedPoint!.longitude != target.longitude)) {
      _lastAnimatedPoint = target;
      final zoom = widget.viewModel.selectedDestination != null ? 11.5 : 10.2;
      _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(target.latitude, target.longitude),
          zoom,
        ),
      );
    }
  }

  Set<Polyline> _buildPolylines() {
    if (!widget.viewModel.showTrails) return const {};
    final polylines = <Polyline>{};
    for (final trail in widget.viewModel.trails) {
      final isSelected = widget.viewModel.selectedTrail?.id == trail.id;
      polylines.add(
        Polyline(
          polylineId: PolylineId('trail_${trail.id}'),
          points: trail.waypoints
              .map((w) => LatLng(w.location.latitude, w.location.longitude))
              .toList(),
          color: isSelected
              ? AppTheme.crimson
              : AppTheme.glacierBlue.withValues(alpha: 0.55),
          width: isSelected ? 5 : 3,
          consumeTapEvents: true,
          onTap: () => widget.viewModel.selectTrailById(trail.id),
        ),
      );
    }
    return polylines;
  }

  Set<Marker> _buildMarkers() {
    final markers = <Marker>{};

    if (widget.viewModel.showDestinations) {
      for (final dest in widget.viewModel.destinations) {
        final isSelected = widget.viewModel.selectedDestination?.id == dest.id;
        markers.add(
          Marker(
            markerId: MarkerId('dest_${dest.id}'),
            position: LatLng(dest.location.latitude, dest.location.longitude),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              isSelected
                  ? BitmapDescriptor.hueRed
                  : BitmapDescriptor.hueAzure,
            ),
            infoWindow: InfoWindow(
              title: dest.name,
              snippet: '${dest.category.label} · ${dest.elevationMeters}m',
            ),
            onTap: () => widget.viewModel.selectDestinationById(dest.id),
          ),
        );
      }
    }

    if (widget.viewModel.showTrails) {
      final selectedTrail = widget.viewModel.selectedTrail;
      if (selectedTrail != null) {
        for (var i = 0; i < selectedTrail.waypoints.length; i++) {
          final wp = selectedTrail.waypoints[i];
          final isActive = i == widget.viewModel.selectedWaypointIndex;
          final hue = isActive
              ? BitmapDescriptor.hueRose
              : (wp.isAcclimatizationStop
                  ? BitmapDescriptor.hueOrange
                  : BitmapDescriptor.hueGreen);
          markers.add(
            Marker(
              markerId: MarkerId('wp_${selectedTrail.id}_$i'),
              position: LatLng(wp.location.latitude, wp.location.longitude),
              icon: BitmapDescriptor.defaultMarkerWithHue(hue),
              infoWindow: InfoWindow(
                title: 'Day ${wp.day}: ${wp.name}',
                snippet: '${wp.elevationMeters}m · ${wp.summary}',
              ),
              onTap: () => widget.viewModel.selectWaypoint(i),
            ),
          );
        }
      } else {
        for (final trail in widget.viewModel.trails) {
          if (trail.waypoints.isEmpty) continue;
          final start = trail.waypoints.first;
          markers.add(
            Marker(
              markerId: MarkerId('trail_start_${trail.id}'),
              position:
                  LatLng(start.location.latitude, start.location.longitude),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueOrange,
              ),
              infoWindow: InfoWindow(
                title: trail.name,
                snippet: '${trail.daysLabel} · ${trail.maxElevationMeters}m',
              ),
              onTap: () => widget.viewModel.selectTrailById(trail.id),
            ),
          );
        }
      }
    }

    return markers;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final vm = widget.viewModel;
        final focus = vm.focusPoint;

        return Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  if (vm.useTopoFallback)
                    _OfflineTopoMapCanvas(viewModel: vm)
                  else
                    GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: LatLng(focus.latitude, focus.longitude),
                        zoom: 7.4,
                      ),
                      mapType: vm.mapType,
                      polylines: _buildPolylines(),
                      markers: _buildMarkers(),
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: true,
                      compassEnabled: true,
                      onMapCreated: (controller) {
                        _mapController = controller;
                        _onMapStateChanged();
                      },
                    ),
                  Positioned(
                    top: 10,
                    left: 12,
                    right: 12,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            avatar: const Icon(Icons.terrain, size: 16),
                            label: const Text('Trails'),
                            selected: vm.showTrails,
                            onSelected: (_) => vm.toggleShowTrails(),
                            backgroundColor: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          FilterChip(
                            avatar: const Icon(Icons.place, size: 16),
                            label: const Text('Destinations'),
                            selected: vm.showDestinations,
                            onSelected: (_) => vm.toggleShowDestinations(),
                            backgroundColor: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          ActionChip(
                            avatar: Icon(
                              vm.useTopoFallback
                                  ? Icons.map_outlined
                                  : Icons.layers_outlined,
                              size: 16,
                            ),
                            label: Text(
                              vm.useTopoFallback
                                  ? 'Switch to Google Map'
                                  : 'Topo Preview',
                            ),
                            backgroundColor: Colors.white,
                            onPressed: vm.toggleTopoFallback,
                          ),
                          if (!vm.useTopoFallback) ...[
                            const SizedBox(width: 6),
                            PopupMenuButton<MapType>(
                              initialValue: vm.mapType,
                              onSelected: vm.setMapType,
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: MapType.terrain,
                                  child: Text('Terrain (Best for Trails)'),
                                ),
                                PopupMenuItem(
                                  value: MapType.hybrid,
                                  child: Text('Satellite + Labels'),
                                ),
                                PopupMenuItem(
                                  value: MapType.normal,
                                  child: Text('Standard Road Map'),
                                ),
                              ],
                              child: Chip(
                                avatar: const Icon(Icons.satellite_alt, size: 16),
                                label: Text(_mapTypeLabel(vm.mapType)),
                                backgroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _MapInspectorPanel(
              viewModel: vm,
              trailsViewModel: widget.trailsViewModel,
              expanded: _sheetExpanded,
              onToggleExpand: () =>
                  setState(() => _sheetExpanded = !_sheetExpanded),
            ),
          ],
        );
      },
    );
  }

  String _mapTypeLabel(MapType type) {
    return switch (type) {
      MapType.terrain => 'Terrain',
      MapType.hybrid => 'Satellite',
      MapType.satellite => 'Satellite',
      _ => 'Normal',
    };
  }
}

class _MapInspectorPanel extends StatelessWidget {
  const _MapInspectorPanel({
    required this.viewModel,
    required this.trailsViewModel,
    required this.expanded,
    required this.onToggleExpand,
  });

  final MapViewModel viewModel;
  final TrailsViewModel trailsViewModel;
  final bool expanded;
  final VoidCallback onToggleExpand;

  @override
  Widget build(BuildContext context) {
    final trail = viewModel.selectedTrail;
    final dest = viewModel.selectedDestination;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onToggleExpand,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
              child: Column(
                children: [
                  Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          trail != null
                              ? '${trail.name} · ${trail.maxElevationMeters}m'
                              : (dest != null
                                  ? '${dest.name} · ${dest.elevationMeters}m'
                                  : 'Select a Trail or Destination'),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            color: AppTheme.alpineSlate,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: onToggleExpand,
                        icon: Icon(
                          expanded
                              ? Icons.keyboard_arrow_down
                              : Icons.show_chart,
                          size: 18,
                        ),
                        label: Text(
                          expanded
                              ? 'Hide'
                              : (trail != null ? 'Elevation' : 'Details'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              children: [
                ...viewModel.trails.map((t) {
                  final active = trail?.id == t.id;
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(t.name.split(' (').first),
                      selected: active,
                      onSelected: (_) => viewModel.selectTrailById(t.id),
                      visualDensity: VisualDensity.compact,
                    ),
                  );
                }),
                ...viewModel.destinations.map((d) {
                  final active = dest?.id == d.id;
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      avatar: const Icon(Icons.location_on, size: 14),
                      label: Text(d.name.split(' (').first),
                      selected: active,
                      onSelected: (_) => viewModel.selectDestinationById(d.id),
                      visualDensity: VisualDensity.compact,
                    ),
                  );
                }),
              ],
            ),
          ),
          if (expanded && trail != null)
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 280),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevationChart(
                      waypoints: trail.waypoints,
                      selectedIndex: viewModel.selectedWaypointIndex,
                      onSelectWaypoint: viewModel.selectWaypoint,
                      height: 120,
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TrailDetailScreen(
                              trail: trail,
                              viewModel: trailsViewModel,
                              onOpenOnMap: () =>
                                  viewModel.selectTrailById(trail.id),
                            ),
                          ),
                        );
                      },
                      child: const Text('Open Full Trail Guide'),
                    ),
                  ],
                ),
              ),
            )
          else if (expanded && dest != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dest.tagline,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Stay: ${dest.recommendedDays} · Best: ${dest.bestMonthsLabel}',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Colors.black.withValues(alpha: 0.65),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    dest.localTip,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppTheme.pineGreen,
                    ),
                  ),
                ],
              ),
            )
          else
            const SizedBox(height: 10),
        ],
      ),
    );
  }
}

/// Interactive vector topographic preview of Nepal used when offline or
/// when running without a Google Maps API key configured yet.
class _OfflineTopoMapCanvas extends StatelessWidget {
  const _OfflineTopoMapCanvas({required this.viewModel});

  final MapViewModel viewModel;

  static const double _minLat = 27.15;
  static const double _maxLat = 29.45;
  static const double _minLon = 83.05;
  static const double _maxLon = 87.20;

  Offset _project(GeoPoint p, Size size) {
    final x = ((p.longitude - _minLon) / (_maxLon - _minLon)) * size.width;
    final y = (1.0 - ((p.latitude - _minLat) / (_maxLat - _minLat))) *
        size.height;
    return Offset(x, y);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE7EFF5), Color(0xFFF3EFE6)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          return Stack(
            children: [
              CustomPaint(
                size: size,
                painter: _TopoCanvasPainter(
                  trails: viewModel.showTrails ? viewModel.trails : const [],
                  selectedTrailId: viewModel.selectedTrail?.id,
                  selectedWaypointIndex: viewModel.selectedWaypointIndex,
                  project: (p) => _project(p, size),
                ),
              ),
              if (viewModel.showDestinations)
                ...viewModel.destinations.map((dest) {
                  final pt = _project(dest.location, size);
                  final isSelected =
                      viewModel.selectedDestination?.id == dest.id;
                  return Positioned(
                    left: math.max(4, pt.dx - 14),
                    top: math.max(54, pt.dy - 14),
                    child: GestureDetector(
                      onTap: () => viewModel.selectDestinationById(dest.id),
                      child: Column(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: isSelected ? 30 : 22,
                            color: isSelected
                                ? AppTheme.crimson
                                : AppTheme.glacierBlue,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              dest.name.split(' ').first,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              if (viewModel.showTrails)
                ...viewModel.trails.map((trail) {
                  if (trail.waypoints.isEmpty) return const SizedBox.shrink();
                  final pt = _project(trail.waypoints.last.location, size);
                  final isSelected = viewModel.selectedTrail?.id == trail.id;
                  return Positioned(
                    left: math.max(4, pt.dx - 30),
                    top: math.max(54, pt.dy - 22),
                    child: GestureDetector(
                      onTap: () => viewModel.selectTrailById(trail.id),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.crimson
                              : AppTheme.alpineSlate.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          trail.name.split(' ').first,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              Positioned(
                bottom: 12,
                left: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Offline Topographic Preview · Tap pins or use Google Map toggle',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TopoCanvasPainter extends CustomPainter {
  _TopoCanvasPainter({
    required this.trails,
    required this.selectedTrailId,
    required this.selectedWaypointIndex,
    required this.project,
  });

  final List<Trail> trails;
  final String? selectedTrailId;
  final int selectedWaypointIndex;
  final Offset Function(GeoPoint) project;

  @override
  void paint(Canvas canvas, Size size) {
    // Subtle contour grid lines
    final contourPaint = Paint()
      ..color = AppTheme.alpineSlate.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 1; i <= 5; i++) {
      final y = size.height * (i / 6.0);
      final path = Path()..moveTo(0, y);
      for (var x = 0.0; x <= size.width; x += 40) {
        path.lineTo(x, y + math.sin(x * 0.02 + i) * 10);
      }
      canvas.drawPath(path, contourPaint);
    }

    // Draw trail polylines
    for (final trail in trails) {
      if (trail.waypoints.length < 2) continue;
      final isSelected = trail.id == selectedTrailId;
      final path = Path();
      for (var i = 0; i < trail.waypoints.length; i++) {
        final pt = project(trail.waypoints[i].location);
        if (i == 0) {
          path.moveTo(pt.dx, pt.dy);
        } else {
          path.lineTo(pt.dx, pt.dy);
        }
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = isSelected
              ? AppTheme.crimson
              : AppTheme.glacierBlue.withValues(alpha: 0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = isSelected ? 3.5 : 2.0
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );

      if (isSelected) {
        for (var i = 0; i < trail.waypoints.length; i++) {
          final pt = project(trail.waypoints[i].location);
          final active = i == selectedWaypointIndex;
          canvas.drawCircle(
            pt,
            active ? 7 : 4,
            Paint()..color = active ? AppTheme.crimson : AppTheme.saffron,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TopoCanvasPainter oldDelegate) {
    return oldDelegate.selectedTrailId != selectedTrailId ||
        oldDelegate.selectedWaypointIndex != selectedWaypointIndex ||
        oldDelegate.trails != trails;
  }
}
