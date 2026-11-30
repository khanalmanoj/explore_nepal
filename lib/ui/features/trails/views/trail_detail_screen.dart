import 'package:flutter/material.dart';

import '../../../../domain/models/trail.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/elevation_chart.dart';
import '../view_models/trails_view_model.dart';

class TrailDetailScreen extends StatefulWidget {
  const TrailDetailScreen({
    super.key,
    required this.trail,
    required this.viewModel,
    required this.onOpenOnMap,
  });

  final Trail trail;
  final TrailsViewModel viewModel;
  final VoidCallback onOpenOnMap;

  @override
  State<TrailDetailScreen> createState() => _TrailDetailScreenState();
}

class _TrailDetailScreenState extends State<TrailDetailScreen> {
  int _selectedWaypoint = 0;

  @override
  Widget build(BuildContext context) {
    final trail = widget.trail;
    final diffColor = AppTheme.difficultyColor(trail.difficulty);

    return Scaffold(
      appBar: AppBar(
        title: Text(trail.name),
        actions: [
          ListenableBuilder(
            listenable: widget.viewModel,
            builder: (context, _) {
              final saved = widget.viewModel.isSaved(trail.id);
              return IconButton(
                tooltip: saved ? 'Remove bookmark' : 'Save trail',
                icon: Icon(
                  saved ? Icons.bookmark : Icons.bookmark_border,
                  color: saved ? AppTheme.crimson : null,
                ),
                onPressed: () => widget.viewModel.toggleSaved(trail.id),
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
              widget.onOpenOnMap();
            },
            icon: const Icon(Icons.map),
            label: const Text('Open Route & Waypoints on Map'),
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
              gradient: LinearGradient(
                colors: [
                  AppTheme.alpineSlate,
                  AppTheme.alpineSlate.withValues(alpha: 0.88),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _HeroChip(label: trail.region.label, color: Colors.white24),
                    _HeroChip(
                      label: trail.difficulty.label,
                      color: diffColor.withValues(alpha: 0.85),
                    ),
                    _HeroChip(label: trail.daysLabel, color: Colors.white24),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  trail.tagline,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  trail.description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.86),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _StatPill(
                      icon: Icons.terrain,
                      label: '${trail.maxElevationMeters} m',
                      caption: 'Max Elevation',
                    ),
                    const SizedBox(width: 10),
                    _StatPill(
                      icon: Icons.route,
                      label: '${trail.distanceKm.toStringAsFixed(0)} km',
                      caption: 'Total Distance',
                    ),
                    const SizedBox(width: 10),
                    _StatPill(
                      icon: Icons.payments_outlined,
                      label: trail.estimatedDailyBudgetUsd.split(' ').first,
                      caption: 'Daily Budget',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Interactive Elevation Profile',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: AppTheme.alpineSlate,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap or drag along the ridge line to inspect altitude & acclimatization stops.',
            style: TextStyle(
              fontSize: 12.5,
              color: Colors.black.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 10),
          ElevationChart(
            waypoints: trail.waypoints,
            selectedIndex: _selectedWaypoint,
            onSelectWaypoint: (idx) => setState(() => _selectedWaypoint = idx),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: trail.hasHighAltitudeRisk
                  ? AppTheme.saffron.withValues(alpha: 0.12)
                  : AppTheme.pineGreen.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  trail.hasHighAltitudeRisk
                      ? Icons.warning_amber_rounded
                      : Icons.verified_user_outlined,
                  color: trail.hasHighAltitudeRisk
                      ? AppTheme.saffron
                      : AppTheme.pineGreen,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Altitude & Safety Note',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        trail.altitudeRiskNote,
                        style: const TextStyle(fontSize: 13, height: 1.35),
                      ),
                    ],
                  ),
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
                    'Permits, Access & Logistics',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.alpineSlate,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.flight_takeoff,
                    title: 'Trailhead Access',
                    body: trail.startHub,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.wb_sunny_outlined,
                    title: 'Best Seasons',
                    body: trail.bestSeasons.join(' · '),
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.badge_outlined,
                    title: 'Required Permits',
                    body: trail.permits.join('\n'),
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    icon: Icons.hiking,
                    title: 'Guide Policy',
                    body: trail.guideNote,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Trail Highlights',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.alpineSlate,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...trail.highlights.map(
                    (h) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.landscape_outlined,
                            size: 18,
                            color: AppTheme.crimson,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(h)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroChip extends StatelessWidget {
  const _HeroChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.label,
    required this.caption,
  });

  final IconData icon;
  final String label;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white70, size: 16),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
            Text(
              caption,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 10.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppTheme.glacierBlue),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                  color: AppTheme.alpineSlate,
                ),
              ),
              const SizedBox(height: 2),
              Text(body, style: const TextStyle(fontSize: 13, height: 1.35)),
            ],
          ),
        ),
      ],
    );
  }
}
