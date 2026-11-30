import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../domain/models/safety_info.dart';
import '../../../core/theme/app_theme.dart';
import '../view_models/safety_view_model.dart';

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key, required this.viewModel});

  final SafetyViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final month = viewModel.selectedMonthInfo;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            _SosSection(
              contacts: viewModel.emergencyContacts,
              onCall: (phone) => _dialNumber(context, phone),
            ),
            const SizedBox(height: 16),
            _SeasonsSection(
              seasons: viewModel.seasons,
              selectedMonth: month,
              onSelectMonth: viewModel.selectMonth,
            ),
            const SizedBox(height: 16),
            _AmsSection(
              guidelines: viewModel.amsGuidelines,
              symptoms: viewModel.lakeLouiseSymptoms,
              viewModel: viewModel,
            ),
            const SizedBox(height: 16),
            _PackingChecklistSection(viewModel: viewModel),
          ],
        );
      },
    );
  }

  Future<void> _dialNumber(BuildContext context, String phone) async {
    final clean = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: clean);
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Dial $phone on your phone')),
      );
    }
  }
}

class _SosSection extends StatelessWidget {
  const _SosSection({
    required this.contacts,
    required this.onCall,
  });

  final List<EmergencyContact> contacts;
  final ValueChanged<String> onCall;

  @override
  Widget build(BuildContext context) {
    return Card(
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
                    color: AppTheme.crimson.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.sos, color: AppTheme.crimson),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nepal Emergency & SOS Contacts',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.alpineSlate,
                        ),
                      ),
                      Text(
                        'Tap any number to call (works offline)',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...contacts.map(
              (c) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: c.isUrgentSos
                      ? AppTheme.crimson.withValues(alpha: 0.05)
                      : AppTheme.warmSand,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  dense: true,
                  title: Text(
                    c.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('${c.subtitle}\n${c.availability}'),
                  isThreeLine: true,
                  trailing: FilledButton.tonalIcon(
                    onPressed: () => onCall(c.phone),
                    icon: const Icon(Icons.phone, size: 16),
                    label: Text(c.phone),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeasonsSection extends StatelessWidget {
  const _SeasonsSection({
    required this.seasons,
    required this.selectedMonth,
    required this.onSelectMonth,
  });

  final List<SeasonMonthInfo> seasons;
  final SeasonMonthInfo selectedMonth;
  final ValueChanged<int> onSelectMonth;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Weather & Best Season Calendar',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.alpineSlate,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Tap a month to check trail visibility & monsoon regions.',
              style: TextStyle(
                fontSize: 12.5,
                color: Colors.black.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: seasons.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (context, index) {
                  final m = seasons[index];
                  final selected = m.monthNumber == selectedMonth.monthNumber;
                  return ChoiceChip(
                    label: Text(m.shortName),
                    selected: selected,
                    onSelected: (_) => onSelectMonth(m.monthNumber),
                    visualDensity: VisualDensity.compact,
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.warmSand,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${selectedMonth.fullName} · ${selectedMonth.temperatureRange}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppTheme.alpineSlate,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _RatingBadge(
                        region: 'Himalayas',
                        rating: selectedMonth.himalayaRating,
                      ),
                      _RatingBadge(
                        region: 'Cities & Chitwan',
                        rating: selectedMonth.citiesAndJungleRating,
                      ),
                      _RatingBadge(
                        region: 'Upper Mustang',
                        rating: selectedMonth.rainShadowRating,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    selectedMonth.visibilityNote,
                    style: const TextStyle(fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.region, required this.rating});

  final String region;
  final SeasonRating rating;

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.seasonColor(rating);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$region: ${rating.label}',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _AmsSection extends StatelessWidget {
  const _AmsSection({
    required this.guidelines,
    required this.symptoms,
    required this.viewModel,
  });

  final List<AmsGuideline> guidelines;
  final List<LakeLouiseSymptom> symptoms;
  final SafetyViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final alert = viewModel.isHighAmsAlert;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Altitude Safety (AMS) Guide & Self-Check',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTheme.alpineSlate,
              ),
            ),
            const SizedBox(height: 10),
            ...guidelines.map((g) {
              final isDanger = g.severity.contains('Emergency');
              final color = isDanger
                  ? AppTheme.crimson
                  : (g.severity.contains('Mild')
                      ? AppTheme.saffron
                      : AppTheme.pineGreen);
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      g.title,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      g.description,
                      style: const TextStyle(fontSize: 12.5, height: 1.35),
                    ),
                  ],
                ),
              );
            }),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Lake Louise AMS Self-Check',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                    color: AppTheme.alpineSlate,
                  ),
                ),
                TextButton(
                  onPressed: viewModel.resetAmsCheck,
                  child: const Text('Reset'),
                ),
              ],
            ),
            ...symptoms.map((symptom) {
              final current = viewModel.scoreForSymptom(symptom.id);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      symptom.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: List.generate(symptom.options.length, (i) {
                        return ChoiceChip(
                          label: Text(
                            symptom.options[i],
                            style: const TextStyle(fontSize: 11.5),
                          ),
                          selected: current == i,
                          onSelected: (_) =>
                              viewModel.setSymptomScore(symptom.id, i),
                          visualDensity: VisualDensity.compact,
                        );
                      }),
                    ),
                  ],
                ),
              );
            }),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (alert ? AppTheme.crimson : AppTheme.glacierBlue)
                    .withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                viewModel.amsAssessmentLabel,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: alert ? AppTheme.crimson : AppTheme.alpineSlate,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PackingChecklistSection extends StatelessWidget {
  const _PackingChecklistSection({required this.viewModel});

  final SafetyViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final items = viewModel.packingItems;
    final packed = viewModel.packedCount;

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
                  'Trekking Essentials & Permits',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.alpineSlate,
                  ),
                ),
                Text(
                  '$packed / ${items.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.pineGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: items.isEmpty ? 0 : packed / items.length,
              borderRadius: BorderRadius.circular(6),
            ),
            const SizedBox(height: 8),
            ...items.map(
              (item) => CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                value: viewModel.isPacked(item.id),
                onChanged: (_) => viewModel.togglePackingItem(item.id),
                title: Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 13,
                    decoration: viewModel.isPacked(item.id)
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                subtitle: Text(
                  item.isEssential
                      ? '${item.category} · Essential'
                      : item.category,
                  style: const TextStyle(fontSize: 11.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
