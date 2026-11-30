import 'package:flutter/material.dart';

import '../../../../domain/models/trail.dart';
import '../../../../domain/models/trail_recommendation.dart';
import '../../../core/theme/app_theme.dart';
import '../view_models/trails_view_model.dart';
import 'trail_detail_screen.dart';

class TrailFinderSheet extends StatelessWidget {
  const TrailFinderSheet({
    super.key,
    required this.viewModel,
    required this.onOpenTrailOnMap,
  });

  final TrailsViewModel viewModel;
  final ValueChanged<String> onOpenTrailOnMap;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.55,
      maxChildSize: 0.96,
      expand: false,
      builder: (context, scrollController) {
        return ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            final recs = viewModel.recommendations;
            return Container(
              decoration: const BoxDecoration(
                color: AppTheme.warmSand,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Which Trail Should I Choose?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.alpineSlate,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tune your trip days, fitness, altitude comfort, and month for tailored Nepal trail matches.',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Colors.black.withValues(alpha: 0.65),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _CriteriaCard(viewModel: viewModel),
                  const SizedBox(height: 18),
                  Text(
                    'Top Trail Matches (${recs.length})',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.alpineSlate,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...recs.take(4).map(
                        (rec) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _RecommendationCard(
                            recommendation: rec,
                            onInspect: () {
                              Navigator.of(context).pop();
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => TrailDetailScreen(
                                    trail: rec.trail,
                                    viewModel: viewModel,
                                    onOpenOnMap: () =>
                                        onOpenTrailOnMap(rec.trail.id),
                                  ),
                                ),
                              );
                            },
                            onShowOnMap: () {
                              Navigator.of(context).pop();
                              onOpenTrailOnMap(rec.trail.id);
                            },
                          ),
                        ),
                      ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _CriteriaCard extends StatelessWidget {
  const _CriteriaCard({required this.viewModel});

  final TrailsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Available Trekking Days',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${viewModel.finderDays} days',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.crimson,
                  ),
                ),
              ],
            ),
            Slider(
              value: viewModel.finderDays.toDouble(),
              min: 2,
              max: 18,
              divisions: 16,
              label: '${viewModel.finderDays} days',
              onChanged: (v) => viewModel.updateFinderDays(v.round()),
            ),
            const SizedBox(height: 6),
            const Text(
              'Fitness & Trekking Experience',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: FitnessLevel.values.map((level) {
                return ChoiceChip(
                  label: Text(level.label),
                  selected: viewModel.finderFitness == level,
                  onSelected: (_) => viewModel.updateFinderFitness(level),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            const Text(
              'Comfortable Max Altitude',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                (3500, '< 3,500m (Low AMS risk)'),
                (4500, '< 4,500m (Moderate)'),
                (5600, '5,000m+ (High Passes)'),
              ].map((opt) {
                return ChoiceChip(
                  label: Text(opt.$2),
                  selected: viewModel.finderMaxAltitude == opt.$1,
                  onSelected: (_) => viewModel.updateFinderMaxAltitude(opt.$1),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Travel Month',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                DropdownButton<TravelMonth>(
                  value: viewModel.finderMonth,
                  underline: const SizedBox.shrink(),
                  onChanged: (month) {
                    if (month != null) viewModel.updateFinderMonth(month);
                  },
                  items: TravelMonth.values
                      .map(
                        (m) => DropdownMenuItem(
                          value: m,
                          child: Text(m.fullName),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Preferred Style (Optional)',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: TrailVibe.values.map((vibe) {
                return FilterChip(
                  label: Text(vibe.label),
                  selected: viewModel.finderVibe == vibe,
                  onSelected: (_) => viewModel.updateFinderVibe(vibe),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({
    required this.recommendation,
    required this.onInspect,
    required this.onShowOnMap,
  });

  final TrailRecommendation recommendation;
  final VoidCallback onInspect;
  final VoidCallback onShowOnMap;

  @override
  Widget build(BuildContext context) {
    final trail = recommendation.trail;
    final scoreColor = recommendation.matchScore >= 80
        ? AppTheme.pineGreen
        : (recommendation.matchScore >= 60
            ? AppTheme.glacierBlue
            : AppTheme.saffron);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        trail.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.alpineSlate,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${trail.region.label} · ${trail.daysLabel} · Max ${trail.maxElevationMeters}m',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: Colors.black.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: scoreColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${recommendation.matchScore}% match',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12.5,
                      color: scoreColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...recommendation.reasons.take(3).map(
                  (reason) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          size: 16,
                          color: AppTheme.pineGreen,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            reason,
                            style: const TextStyle(fontSize: 12.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            if (recommendation.cautionNote != null) ...[
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppTheme.saffron,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      recommendation.cautionNote!,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppTheme.saffron,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onShowOnMap,
                    icon: const Icon(Icons.map_outlined, size: 18),
                    label: const Text('Map'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: onInspect,
                    child: const Text('View Details'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
