import 'package:flutter/material.dart';

import '../../../../domain/models/destination.dart';
import '../../../core/theme/app_theme.dart';
import '../../trails/view_models/trails_view_model.dart';
import '../view_models/destinations_view_model.dart';
import 'destination_detail_screen.dart';

class DestinationsScreen extends StatelessWidget {
  const DestinationsScreen({
    super.key,
    required this.viewModel,
    required this.trailsViewModel,
    required this.onOpenDestinationOnMap,
    required this.onOpenTrailOnMap,
  });

  final DestinationsViewModel viewModel;
  final TrailsViewModel trailsViewModel;
  final ValueChanged<String> onOpenDestinationOnMap;
  final ValueChanged<String> onOpenTrailOnMap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final destinations = viewModel.filteredDestinations;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      onChanged: viewModel.setSearchQuery,
                      decoration: const InputDecoration(
                        hintText: 'Search Kathmandu, Pokhara, Chitwan, Lumbini...',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: DestinationCategory.values.map((category) {
                          final selected =
                              viewModel.selectedCategory == category;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              label: Text(category.label),
                              selected: selected,
                              onSelected: (_) =>
                                  viewModel.setCategoryFilter(category),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              sliver: SliverList.separated(
                itemCount: destinations.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final dest = destinations[index];
                  return _DestinationCard(
                    destination: dest,
                    isSaved: viewModel.isSaved(dest.id),
                    onToggleSave: () => viewModel.toggleSaved(dest.id),
                    onOpenMap: () => onOpenDestinationOnMap(dest.id),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => DestinationDetailScreen(
                            destination: dest,
                            viewModel: viewModel,
                            trailsViewModel: trailsViewModel,
                            onOpenDestinationOnMap: () =>
                                onOpenDestinationOnMap(dest.id),
                            onOpenTrailOnMap: onOpenTrailOnMap,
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
}

class _DestinationCard extends StatelessWidget {
  const _DestinationCard({
    required this.destination,
    required this.isSaved,
    required this.onToggleSave,
    required this.onOpenMap,
    required this.onTap,
  });

  final Destination destination;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onOpenMap;
  final VoidCallback onTap;

  IconData _categoryIcon(DestinationCategory category) {
    return switch (category) {
      DestinationCategory.heritage => Icons.temple_buddhist_outlined,
      DestinationCategory.nature => Icons.forest_outlined,
      DestinationCategory.adventure => Icons.kayaking_outlined,
      DestinationCategory.spiritual => Icons.self_improvement_outlined,
      DestinationCategory.mountainView => Icons.landscape_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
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
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.glacierBlue.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _categoryIcon(destination.category),
                      color: AppTheme.glacierBlue,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          destination.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.alpineSlate,
                          ),
                        ),
                        Text(
                          '${destination.category.label} · ${destination.elevationMeters} m',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Colors.black.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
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
              const SizedBox(height: 10),
              Text(
                destination.tagline,
                style: TextStyle(
                  fontSize: 13.5,
                  color: Colors.black.withValues(alpha: 0.78),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recommended: ${destination.recommendedDays} · Best ${destination.bestMonthsLabel}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: onOpenMap,
                    icon: const Icon(Icons.location_on_outlined, size: 18),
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
