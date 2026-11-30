import 'package:flutter/material.dart';

import '../../../../domain/models/trail.dart';
import '../../../core/theme/app_theme.dart';
import '../view_models/trails_view_model.dart';
import 'trail_detail_screen.dart';
import 'trail_finder_sheet.dart';

class TrailsScreen extends StatelessWidget {
  const TrailsScreen({
    super.key,
    required this.viewModel,
    required this.onOpenTrailOnMap,
  });

  final TrailsViewModel viewModel;
  final ValueChanged<String> onOpenTrailOnMap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final trails = viewModel.filteredTrails;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TrailFinderBanner(
                      onTap: () => _openFinder(context),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      onChanged: viewModel.setSearchQuery,
                      decoration: const InputDecoration(
                        hintText: 'Search Everest, Poon Hill, Pokhara, Langtang...',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ...TrailDifficulty.values.map((diff) {
                            final selected =
                                viewModel.selectedDifficulty == diff;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(diff.label),
                                selected: selected,
                                onSelected: (_) =>
                                    viewModel.setDifficultyFilter(diff),
                              ),
                            );
                          }),
                          ...NepalRegion.values.map((region) {
                            final selected = viewModel.selectedRegion == region;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(region.label),
                                selected: selected,
                                onSelected: (_) =>
                                    viewModel.setRegionFilter(region),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (trails.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.landscape_outlined, size: 48),
                      const SizedBox(height: 8),
                      const Text('No trails match those filters'),
                      TextButton(
                        onPressed: viewModel.clearFilters,
                        child: const Text('Reset filters'),
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverList.separated(
                  itemCount: trails.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final trail = trails[index];
                    return _TrailCard(
                      trail: trail,
                      isSaved: viewModel.isSaved(trail.id),
                      onToggleSave: () => viewModel.toggleSaved(trail.id),
                      onOpenMap: () => onOpenTrailOnMap(trail.id),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TrailDetailScreen(
                              trail: trail,
                              viewModel: viewModel,
                              onOpenOnMap: () => onOpenTrailOnMap(trail.id),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }

  void _openFinder(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => TrailFinderSheet(
        viewModel: viewModel,
        onOpenTrailOnMap: onOpenTrailOnMap,
      ),
    );
  }
}

class _TrailFinderBanner extends StatelessWidget {
  const _TrailFinderBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.crimson, Color(0xFF8C1D24)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'SMART TRAIL MATCHER',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Not sure which trail to choose?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Match by days, fitness, altitude limit & season.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.explore,
                color: AppTheme.crimson,
                size: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrailCard extends StatelessWidget {
  const _TrailCard({
    required this.trail,
    required this.isSaved,
    required this.onToggleSave,
    required this.onOpenMap,
    required this.onTap,
  });

  final Trail trail;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onOpenMap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final diffColor = AppTheme.difficultyColor(trail.difficulty);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: diffColor.withValues(alpha: 0.13),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      trail.difficulty.label,
                      style: TextStyle(
                        color: diffColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    trail.region.label,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.black.withValues(alpha: 0.55),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: onToggleSave,
                    icon: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                      color: isSaved ? AppTheme.crimson : Colors.black45,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                trail.name,
                style: const TextStyle(
                  fontSize: 17.5,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.alpineSlate,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                trail.tagline,
                style: TextStyle(
                  fontSize: 13.5,
                  color: Colors.black.withValues(alpha: 0.7),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 14,
                runSpacing: 6,
                children: [
                  _Metric(Icons.schedule, trail.daysLabel),
                  _Metric(Icons.terrain, '${trail.maxElevationMeters} m max'),
                  _Metric(
                    Icons.straighten,
                    '${trail.distanceKm.toStringAsFixed(0)} km',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Best: ${trail.bestSeasons.join(' · ')}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black.withValues(alpha: 0.6),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: onOpenMap,
                    icon: const Icon(Icons.map_outlined, size: 18),
                    label: const Text('Map'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppTheme.glacierBlue),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: AppTheme.alpineSlate,
          ),
        ),
      ],
    );
  }
}
