import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../destinations/view_models/destinations_view_model.dart';
import '../../destinations/views/destinations_screen.dart';
import '../../map/view_models/map_view_model.dart';
import '../../map/views/explore_map_screen.dart';
import '../../safety/view_models/safety_view_model.dart';
import '../../safety/views/safety_screen.dart';
import '../../trails/view_models/trails_view_model.dart';
import '../../trails/views/trails_screen.dart';
import '../view_models/home_view_model.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.homeViewModel,
    required this.trailsViewModel,
    required this.destinationsViewModel,
    required this.mapViewModel,
    required this.safetyViewModel,
  });

  final HomeViewModel homeViewModel;
  final TrailsViewModel trailsViewModel;
  final DestinationsViewModel destinationsViewModel;
  final MapViewModel mapViewModel;
  final SafetyViewModel safetyViewModel;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  @override
  void initState() {
    super.initState();
    widget.homeViewModel.addListener(_handleMapHandoff);
  }

  @override
  void dispose() {
    widget.homeViewModel.removeListener(_handleMapHandoff);
    super.dispose();
  }

  void _handleMapHandoff() {
    final trailId = widget.homeViewModel.pendingMapTrailId;
    final destId = widget.homeViewModel.pendingMapDestinationId;
    if (trailId != null) {
      widget.mapViewModel.selectTrailById(trailId);
      widget.homeViewModel.clearPendingMapFocus();
    } else if (destId != null) {
      widget.mapViewModel.selectDestinationById(destId);
      widget.homeViewModel.clearPendingMapFocus();
    }
  }

  static const _titles = [
    'Explore Nepal · Trails',
    'Nepal Destinations',
    'Interactive Map & Elevation',
    'Safety, Seasons & SOS',
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.homeViewModel,
      builder: (context, _) {
        final tabIndex = widget.homeViewModel.selectedTabIndex;
        final isWide = MediaQuery.sizeOf(context).width >= 760;

        final pages = [
          TrailsScreen(
            viewModel: widget.trailsViewModel,
            onOpenTrailOnMap: widget.homeViewModel.openTrailOnMap,
          ),
          DestinationsScreen(
            viewModel: widget.destinationsViewModel,
            trailsViewModel: widget.trailsViewModel,
            onOpenDestinationOnMap: widget.homeViewModel.openDestinationOnMap,
            onOpenTrailOnMap: widget.homeViewModel.openTrailOnMap,
          ),
          ExploreMapScreen(
            viewModel: widget.mapViewModel,
            trailsViewModel: widget.trailsViewModel,
          ),
          SafetyScreen(viewModel: widget.safetyViewModel),
        ];

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppTheme.crimson.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.landscape,
                    color: AppTheme.crimson,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    _titles[tabIndex],
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          body: isWide
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: tabIndex,
                      onDestinationSelected: widget.homeViewModel.selectTab,
                      labelType: NavigationRailLabelType.all,
                      destinations: const [
                        NavigationRailDestination(
                          icon: Icon(Icons.hiking_outlined),
                          selectedIcon: Icon(Icons.hiking),
                          label: Text('Trails'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.temple_buddhist_outlined),
                          selectedIcon: Icon(Icons.temple_buddhist),
                          label: Text('Places'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.map_outlined),
                          selectedIcon: Icon(Icons.map),
                          label: Text('Map'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.health_and_safety_outlined),
                          selectedIcon: Icon(Icons.health_and_safety),
                          label: Text('Safety'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: IndexedStack(index: tabIndex, children: pages),
                    ),
                  ],
                )
              : IndexedStack(index: tabIndex, children: pages),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: tabIndex,
                  onDestinationSelected: widget.homeViewModel.selectTab,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.hiking_outlined),
                      selectedIcon: Icon(Icons.hiking),
                      label: 'Trails',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.temple_buddhist_outlined),
                      selectedIcon: Icon(Icons.temple_buddhist),
                      label: 'Places',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.map_outlined),
                      selectedIcon: Icon(Icons.map),
                      label: 'Map',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.health_and_safety_outlined),
                      selectedIcon: Icon(Icons.health_and_safety),
                      label: 'Safety',
                    ),
                  ],
                ),
        );
      },
    );
  }
}
