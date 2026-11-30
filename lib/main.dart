import 'package:flutter/material.dart';

import 'data/repositories/destination_repository.dart';
import 'data/repositories/safety_repository.dart';
import 'data/repositories/trail_repository.dart';
import 'data/services/nepal_catalog_service.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/destinations/view_models/destinations_view_model.dart';
import 'ui/features/home/view_models/home_view_model.dart';
import 'ui/features/home/views/home_shell.dart';
import 'ui/features/map/view_models/map_view_model.dart';
import 'ui/features/safety/view_models/safety_view_model.dart';
import 'ui/features/trails/view_models/trails_view_model.dart';

void main() {
  const catalogService = NepalCatalogService();
  final trailRepository = TrailRepository(catalogService: catalogService);
  final destinationRepository =
      DestinationRepository(catalogService: catalogService);
  final safetyRepository = SafetyRepository(catalogService: catalogService);

  runApp(
    ExploreNepalApp(
      trailRepository: trailRepository,
      destinationRepository: destinationRepository,
      safetyRepository: safetyRepository,
    ),
  );
}

class ExploreNepalApp extends StatefulWidget {
  const ExploreNepalApp({
    super.key,
    required this.trailRepository,
    required this.destinationRepository,
    required this.safetyRepository,
    this.useInteractiveMapFallback = false,
  });

  final TrailRepository trailRepository;
  final DestinationRepository destinationRepository;
  final SafetyRepository safetyRepository;
  final bool useInteractiveMapFallback;

  @override
  State<ExploreNepalApp> createState() => _ExploreNepalAppState();
}

class _ExploreNepalAppState extends State<ExploreNepalApp> {
  late final HomeViewModel _homeViewModel;
  late final TrailsViewModel _trailsViewModel;
  late final DestinationsViewModel _destinationsViewModel;
  late final MapViewModel _mapViewModel;
  late final SafetyViewModel _safetyViewModel;

  @override
  void initState() {
    super.initState();
    _homeViewModel = HomeViewModel();
    _trailsViewModel = TrailsViewModel(
      trailRepository: widget.trailRepository,
    );
    _destinationsViewModel = DestinationsViewModel(
      destinationRepository: widget.destinationRepository,
      trailRepository: widget.trailRepository,
    );
    _mapViewModel = MapViewModel(
      trailRepository: widget.trailRepository,
      destinationRepository: widget.destinationRepository,
      useInteractiveFallbackByDefault: widget.useInteractiveMapFallback,
    );
    _safetyViewModel = SafetyViewModel(
      safetyRepository: widget.safetyRepository,
    );
  }

  @override
  void dispose() {
    _homeViewModel.dispose();
    _trailsViewModel.dispose();
    _destinationsViewModel.dispose();
    _mapViewModel.dispose();
    _safetyViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Nepal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HomeShell(
        homeViewModel: _homeViewModel,
        trailsViewModel: _trailsViewModel,
        destinationsViewModel: _destinationsViewModel,
        mapViewModel: _mapViewModel,
        safetyViewModel: _safetyViewModel,
      ),
    );
  }
}
