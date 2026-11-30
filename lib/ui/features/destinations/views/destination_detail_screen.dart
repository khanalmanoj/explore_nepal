import 'package:flutter/material.dart';

import '../../../../domain/models/destination.dart';
import '../../../core/theme/app_theme.dart';
import '../../trails/view_models/trails_view_model.dart';
import '../../trails/views/trail_detail_screen.dart';
import '../view_models/destinations_view_model.dart';

class DestinationDetailScreen extends StatelessWidget {
  const DestinationDetailScreen({
    super.key,
    required this.destination,
    required this.viewModel,
    required this.trailsViewModel,
    required this.onOpenDestinationOnMap,
    required this.onOpenTrailOnMap,
  });

  final Destination destination;
  final DestinationsViewModel viewModel;
  final TrailsViewModel trailsViewModel;
  final VoidCallback onOpenDestinationOnMap;
  final ValueChanged<String> onOpenTrailOnMap;

  @override
  Widget build(BuildContext context) {
    final nearbyTrails = viewModel.getNearbyTrails(destination);

    return Scaffold(
      appBar: AppBar(
        title: Text(destination.name),
        actions: [
          ListenableBuilder(
            listenable: viewModel,
            builder: (context, _) {
              final saved = viewModel.isSaved(destination.id);
              return IconButton(
                onPressed: () => viewModel.toggleSaved(destination.id),
                icon: Icon(
                  saved ? Icons.bookmark : Icons.bookmark_border,
                  color: saved ? AppTheme.crimson : null,
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            onPressed: () {
              Navigator.of(context).pop();
              onOpenDestinationOnMap();
            },
            icon: const Icon(Icons.location_on_outlined),
            label: const Text('Pin Destination on Google Maps'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1D4E6B), AppTheme.alpineSlate],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${destination.category.label} · ${destination.province}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  destination.tagline,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  destination.description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _Pill('${destination.elevationMeters} m elev.'),
                    _Pill('Stay: ${destination.recommendedDays}'),
                    _Pill('Best: ${destination.bestMonthsLabel}'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Must-See Highlights',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.alpineSlate,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...destination.highlights.map(
                    (h) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.place_outlined,
                            size: 19,
                            color: AppTheme.crimson,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  h.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  h.description,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.black.withValues(alpha: 0.72),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Getting There & Local Tip',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.alpineSlate,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.directions_bus_outlined,
                        size: 18,
                        color: AppTheme.glacierBlue,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(destination.gettingThere)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.pineGreen.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.tips_and_updates_outlined,
                          size: 18,
                          color: AppTheme.pineGreen,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            destination.localTip,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (nearbyTrails.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Text(
              'Nearby Hiking Trails',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppTheme.alpineSlate,
              ),
            ),
            const SizedBox(height: 8),
            ...nearbyTrails.map(
              (trail) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.terrain, color: AppTheme.crimson),
                  title: Text(
                    trail.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${trail.daysLabel} · ${trail.difficulty.label} · ${trail.maxElevationMeters}m',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => TrailDetailScreen(
                          trail: trail,
                          viewModel: trailsViewModel,
                          onOpenOnMap: () => onOpenTrailOnMap(trail.id),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
