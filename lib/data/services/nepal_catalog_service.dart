import '../../domain/models/destination.dart';
import '../../domain/models/safety_info.dart';
import '../../domain/models/trail.dart';

/// Stateless offline-first catalog service providing curated Nepal trails,
/// destinations, weather calendars, AMS guidance, and emergency SOS contacts.
class NepalCatalogService {
  const NepalCatalogService();

  List<Trail> fetchTrails() => _trails;

  List<Destination> fetchDestinations() => _destinations;

  List<SeasonMonthInfo> fetchSeasonCalendar() => _seasons;

  List<EmergencyContact> fetchEmergencyContacts() => _emergencyContacts;

  List<AmsGuideline> fetchAmsGuidelines() => _amsGuidelines;

  List<LakeLouiseSymptom> fetchLakeLouiseSymptoms() => _lakeLouiseSymptoms;

  List<PackingItem> fetchPackingChecklist() => _packingItems;
}

const List<Trail> _trails = [
  Trail(
    id: 'ebc',
    name: 'Everest Base Camp (EBC)',
    region: NepalRegion.everest,
    tagline: 'Walk beneath the world\'s highest peaks to the foot of Everest',
    description:
        'Nepal\'s iconic Khumbu expedition route climbs through Sherpa villages, '
        'suspension bridges festooned with prayer flags, and ancient monasteries '
        'to Everest Base Camp and the sunrise viewpoint of Kala Patthar.',
    difficulty: TrailDifficulty.challenging,
    vibes: [TrailVibe.classicTeaHouse, TrailVibe.highPassChallenge],
    minDays: 12,
    maxDays: 14,
    distanceKm: 130,
    startElevationMeters: 2860,
    maxElevationMeters: 5545,
    bestSeasons: ['Spring (Mar–May)', 'Autumn (Oct–Nov)'],
    bestMonths: [3, 4, 5, 10, 11],
    permits: [
      'Khumbu Pasang Lhamu Rural Municipality Card (NPR 2,000)',
      'Sagarmatha National Park Entry Permit (NPR 3,000)',
    ],
    guideNote:
        'Licensed guide strongly recommended (Khumbu accepts local municipality card; flights often divert via Ramechhap in peak season).',
    estimatedDailyBudgetUsd: '\$35–\$55/day (tea house & meals)',
    startHub: 'Lukla (35-min flight from Kathmandu / Ramechhap)',
    altitudeRiskNote:
        'High altitude (>5,000m). Two mandatory acclimatization stops at Namche Bazaar (3,440m) and Dingboche (4,410m).',
    highlights: [
      'Namche Bazaar Sherpa capital & Everest View Hotel panorama',
      'Tengboche Monastery with Ama Dablam backdrop',
      'Khumbu Icefall view from Everest Base Camp (5,364m)',
      '360° Himalayan sunrise from Kala Patthar (5,545m)',
    ],
    waypoints: [
      TrailWaypoint(
        day: 1,
        name: 'Lukla to Phakding',
        elevationMeters: 2610,
        distanceKmFromStart: 8,
        location: GeoPoint(27.6879, 86.7314),
        summary: 'Gentle descent along Dudh Koshi river through pine forests.',
      ),
      TrailWaypoint(
        day: 2,
        name: 'Namche Bazaar',
        elevationMeters: 3440,
        distanceKmFromStart: 19,
        location: GeoPoint(27.8069, 86.7140),
        summary: 'Steep climb past Hillary Suspension Bridge to Sherpa hub.',
        hasHealthPost: true,
      ),
      TrailWaypoint(
        day: 3,
        name: 'Namche Acclimatization',
        elevationMeters: 3880,
        distanceKmFromStart: 24,
        location: GeoPoint(27.8195, 86.7176),
        summary: 'Hike up to Syangboche / Everest View Hotel, sleep low.',
        isAcclimatizationStop: true,
        hasHealthPost: true,
      ),
      TrailWaypoint(
        day: 5,
        name: 'Tengboche Monastery',
        elevationMeters: 3867,
        distanceKmFromStart: 34,
        location: GeoPoint(27.8364, 86.7639),
        summary: 'Spiritual heart of Khumbu facing Ama Dablam & Everest.',
      ),
      TrailWaypoint(
        day: 6,
        name: 'Dingboche',
        elevationMeters: 4410,
        distanceKmFromStart: 45,
        location: GeoPoint(27.8924, 86.8308),
        summary: 'Wind-swept alpine valley; second acclimatization base.',
        isAcclimatizationStop: true,
      ),
      TrailWaypoint(
        day: 8,
        name: 'Lobuche',
        elevationMeters: 4940,
        distanceKmFromStart: 56,
        location: GeoPoint(27.9482, 86.8102),
        summary: 'Pass Thukla memorial stupas along Khumbu Glacier moraine.',
      ),
      TrailWaypoint(
        day: 9,
        name: 'Everest Base Camp',
        elevationMeters: 5364,
        distanceKmFromStart: 65,
        location: GeoPoint(28.0026, 86.8528),
        summary: 'Reach Base Camp on Khumbu Glacier; return to Gorakshep.',
        hasTeaHouse: false,
      ),
      TrailWaypoint(
        day: 10,
        name: 'Kala Patthar Summit',
        elevationMeters: 5545,
        distanceKmFromStart: 69,
        location: GeoPoint(27.9958, 86.8284),
        summary: 'Pre-dawn climb for closest panoramic view of Mt. Everest.',
        hasTeaHouse: false,
      ),
    ],
  ),
  Trail(
    id: 'abc',
    name: 'Annapurna Base Camp (ABC)',
    region: NepalRegion.annapurna,
    tagline: 'Amphitheater of 8,000m glaciers reached from Pokhara',
    description:
        'Descend and ascend through terraced Gurung villages, bamboo groves, '
        'and rhododendron forests right into the dramatic Annapurna Sanctuary, '
        'surrounded 360 degrees by towering snow walls.',
    difficulty: TrailDifficulty.moderate,
    vibes: [TrailVibe.classicTeaHouse, TrailVibe.culturalScenic],
    minDays: 7,
    maxDays: 11,
    distanceKm: 95,
    startElevationMeters: 1070,
    maxElevationMeters: 4130,
    bestSeasons: ['Spring (Mar–May)', 'Autumn (Sep–Nov)'],
    bestMonths: [3, 4, 5, 9, 10, 11],
    permits: [
      'ACAP Permit (NPR 3,000)',
      'TIMS Card (NPR 2,000 via registered trekking agency)',
    ],
    guideNote:
        'Licensed trekking guide required under Nepal Tourism Board TIMS rules.',
    estimatedDailyBudgetUsd: '\$25–\$40/day',
    startHub: 'Pokhara (1.5–2 hr drive to Nayapul / Siwai)',
    altitudeRiskNote:
        'Moderate altitude gain; Machhapuchhre Base Camp (3,700m) helps step up before ABC (4,130m).',
    highlights: [
      'Chhomrong stone staircases & Gurung hospitality',
      'Jhinu Danda natural riverside hot springs',
      'Machhapuchhre Base Camp (Fishtail spire view)',
      'Annapurna I (8,091m) amphitheater sunrise',
    ],
    waypoints: [
      TrailWaypoint(
        day: 1,
        name: 'Siwai / Jhinu Danda',
        elevationMeters: 1780,
        distanceKmFromStart: 9,
        location: GeoPoint(28.3991, 83.8205),
        summary: 'Cross suspension bridge above Modi Khola; riverside hot springs.',
      ),
      TrailWaypoint(
        day: 2,
        name: 'Chhomrong',
        elevationMeters: 2170,
        distanceKmFromStart: 16,
        location: GeoPoint(28.4193, 83.8165),
        summary: 'Gateway Gurung village facing Annapurna South & Hiunchuli.',
      ),
      TrailWaypoint(
        day: 3,
        name: 'Bamboo / Dovan',
        elevationMeters: 2600,
        distanceKmFromStart: 27,
        location: GeoPoint(28.4631, 83.8406),
        summary: 'Cool mossy rhododendron and bamboo canyon trails.',
      ),
      TrailWaypoint(
        day: 4,
        name: 'Deurali',
        elevationMeters: 3230,
        distanceKmFromStart: 36,
        location: GeoPoint(28.4975, 83.8732),
        summary: 'Forest opens into dramatic glacial valley walls.',
      ),
      TrailWaypoint(
        day: 5,
        name: 'Machhapuchhre Base Camp',
        elevationMeters: 3700,
        distanceKmFromStart: 42,
        location: GeoPoint(28.5236, 83.8908),
        summary: 'High alpine gateway beneath sacred Fishtail peak.',
        isAcclimatizationStop: true,
      ),
      TrailWaypoint(
        day: 6,
        name: 'Annapurna Base Camp',
        elevationMeters: 4130,
        distanceKmFromStart: 46,
        location: GeoPoint(28.5300, 83.8781),
        summary: 'Sleep inside the 360° Annapurna Sanctuary glacial bowl.',
      ),
    ],
  ),
  Trail(
    id: 'poon_hill',
    name: 'Ghorepani Poon Hill',
    region: NepalRegion.annapurna,
    tagline: 'Best beginner Himalayan sunrise trek in under 5 days',
    description:
        'A crowd-favorite short trek weaving through charming Magar and Gurung '
        'villages, blooming spring rhododendrons, and rewarding hikers with '
        'golden dawn views over Dhaulagiri and Annapurna South.',
    difficulty: TrailDifficulty.easy,
    vibes: [TrailVibe.shortPanoramic, TrailVibe.culturalScenic],
    minDays: 3,
    maxDays: 5,
    distanceKm: 45,
    startElevationMeters: 1070,
    maxElevationMeters: 3210,
    bestSeasons: ['Almost Year-Round (Best Oct–May)'],
    bestMonths: [1, 2, 3, 4, 5, 9, 10, 11, 12],
    permits: [
      'ACAP Permit (NPR 3,000)',
      'TIMS Card (NPR 2,000)',
    ],
    guideNote: 'Licensed guide required under ACAP/TIMS rules.',
    estimatedDailyBudgetUsd: '\$25–\$35/day',
    startHub: 'Pokhara (1.5 hr drive to Nayapul / Ulleri)',
    altitudeRiskNote:
        'Low AMS risk (max sleeping altitude 2,874m at Ghorepani; viewpoint 3,210m).',
    highlights: [
      '3,200+ stone steps up to Ulleri',
      'Vibrant rhododendron forests in March–April',
      'Poon Hill dawn panorama of 8,000m Dhaulagiri & Annapurna I',
      'Ghandruk traditional Gurung museum village',
    ],
    waypoints: [
      TrailWaypoint(
        day: 1,
        name: 'Nayapul to Ulleri',
        elevationMeters: 1960,
        distanceKmFromStart: 12,
        location: GeoPoint(28.3562, 83.7336),
        summary: 'Warm-up along Bhurungdi Khola and iconic Ulleri stone stairs.',
      ),
      TrailWaypoint(
        day: 2,
        name: 'Ghorepani',
        elevationMeters: 2874,
        distanceKmFromStart: 22,
        location: GeoPoint(28.4023, 83.6997),
        summary: 'Blue-roofed ridge village nestled in rhododendron forest.',
      ),
      TrailWaypoint(
        day: 3,
        name: 'Poon Hill Sunrise',
        elevationMeters: 3210,
        distanceKmFromStart: 25,
        location: GeoPoint(28.4000, 83.6889),
        summary: '45-min pre-dawn hike for sweeping 200km Himalayan skyline.',
        hasTeaHouse: false,
      ),
      TrailWaypoint(
        day: 3,
        name: 'Tadapani',
        elevationMeters: 2630,
        distanceKmFromStart: 32,
        location: GeoPoint(28.3955, 83.7669),
        summary: 'Forest ridge trail with close-up Fishtail views.',
      ),
      TrailWaypoint(
        day: 4,
        name: 'Ghandruk',
        elevationMeters: 1940,
        distanceKmFromStart: 40,
        location: GeoPoint(28.3768, 83.8065),
        summary: 'Slate-roofed cultural village before returning to Pokhara.',
      ),
    ],
  ),
  Trail(
    id: 'langtang',
    name: 'Langtang Valley & Kyanjin Ri',
    region: NepalRegion.langtang,
    tagline: 'Dramatic Tamang heritage & glacier valley closest to Kathmandu',
    description:
        'No domestic flights needed! Drive north from Kathmandu into a lush '
        'gorge that opens into yak pastures, Tibetan-influenced Tamang villages, '
        'and panoramic climbs above Kyanjin Gompa.',
    difficulty: TrailDifficulty.moderate,
    vibes: [TrailVibe.culturalScenic, TrailVibe.classicTeaHouse],
    minDays: 6,
    maxDays: 8,
    distanceKm: 65,
    startElevationMeters: 1550,
    maxElevationMeters: 4773,
    bestSeasons: ['Spring (Mar–May)', 'Autumn (Oct–Nov)'],
    bestMonths: [3, 4, 5, 10, 11],
    permits: [
      'Langtang National Park Permit (NPR 3,000)',
      'TIMS Card (NPR 2,000)',
    ],
    guideNote:
        'No domestic flight risk! Overland bus/jeep from Kathmandu (6–7 hrs).',
    estimatedDailyBudgetUsd: '\$25–\$40/day',
    startHub: 'Syabrubesi (6–7 hr drive from Kathmandu)',
    altitudeRiskNote:
        'Stay 2 nights in Kyanjin Gompa (3,870m) before ascending Kyanjin Ri (4,773m).',
    highlights: [
      'Zero domestic flight cancellations',
      'Yak cheese factory & historic Kyanjin Gompa monastery',
      'Kyanjin Ri (4,773m) summit glacier panorama',
      'Rich Tamang culture and red panda forest habitat',
    ],
    waypoints: [
      TrailWaypoint(
        day: 1,
        name: 'Syabrubesi to Lama Hotel',
        elevationMeters: 2470,
        distanceKmFromStart: 11,
        location: GeoPoint(28.1636, 85.4253),
        summary: 'Follow Langtang Khola through oak, maple, and bamboo woods.',
      ),
      TrailWaypoint(
        day: 2,
        name: 'Langtang Village',
        elevationMeters: 3430,
        distanceKmFromStart: 25,
        location: GeoPoint(28.2134, 85.5078),
        summary: 'Rebuilt stone valley village beneath Langtang Lirung.',
      ),
      TrailWaypoint(
        day: 3,
        name: 'Kyanjin Gompa',
        elevationMeters: 3870,
        distanceKmFromStart: 32,
        location: GeoPoint(28.2128, 85.5673),
        summary: 'High alpine yak pastures, monastery, and local cheese bakery.',
        isAcclimatizationStop: true,
        hasHealthPost: true,
      ),
      TrailWaypoint(
        day: 4,
        name: 'Kyanjin Ri Viewpoint',
        elevationMeters: 4773,
        distanceKmFromStart: 36,
        location: GeoPoint(28.2255, 85.5681),
        summary: 'Non-technical ridge scramble to glaciers and 7,000m peaks.',
        hasTeaHouse: false,
      ),
    ],
  ),
  Trail(
    id: 'mardi_himal',
    name: 'Mardi Himal Ridge',
    region: NepalRegion.annapurna,
    tagline: 'Knife-edge alpine ridge walking right beside Fishtail Mountain',
    description:
        'An uncrowded alternative near Pokhara that quickly climbs out of the '
        'forest onto an airy grassy ridge facing Machhapuchhre (Fishtail) and '
        'Annapurna South.',
    difficulty: TrailDifficulty.moderate,
    vibes: [TrailVibe.quietOffBeat, TrailVibe.shortPanoramic],
    minDays: 4,
    maxDays: 6,
    distanceKm: 42,
    startElevationMeters: 1700,
    maxElevationMeters: 4500,
    bestSeasons: ['Spring (Mar–May)', 'Autumn (Oct–Dec)'],
    bestMonths: [3, 4, 5, 10, 11, 12],
    permits: [
      'ACAP Permit (NPR 3,000)',
      'TIMS Card (NPR 2,000)',
    ],
    guideNote: 'Great 5-day ridge option with Pokhara as base.',
    estimatedDailyBudgetUsd: '\$25–\$38/day',
    startHub: 'Kande / Dhampus (1 hr drive from Pokhara)',
    altitudeRiskNote:
        'Rapid elevation gain from Forest Camp (2,550m) to High Camp (3,580m); hydrate well.',
    highlights: [
      'Cloud-level ridge trail above Modi Khola',
      'Dramatic close-up of Machhapuchhre (6,993m)',
      'Fewer crowds than Poon Hill or ABC',
      'Mardi Himal Base Camp (4,500m) day hike',
    ],
    waypoints: [
      TrailWaypoint(
        day: 1,
        name: 'Deurali / Forest Camp',
        elevationMeters: 2550,
        distanceKmFromStart: 10,
        location: GeoPoint(28.3489, 83.8615),
        summary: 'Mossy ridge ascent from Kande through Australian Camp.',
      ),
      TrailWaypoint(
        day: 2,
        name: 'Low Camp',
        elevationMeters: 2990,
        distanceKmFromStart: 16,
        location: GeoPoint(28.3822, 83.8938),
        summary: 'First views of Fishtail peeking above the tree line.',
      ),
      TrailWaypoint(
        day: 3,
        name: 'High Camp',
        elevationMeters: 3580,
        distanceKmFromStart: 21,
        location: GeoPoint(28.4146, 83.9144),
        summary: 'Open alpine ridge lodges perched above the clouds.',
        isAcclimatizationStop: true,
      ),
      TrailWaypoint(
        day: 4,
        name: 'Mardi Himal Base Camp',
        elevationMeters: 4500,
        distanceKmFromStart: 26,
        location: GeoPoint(28.4481, 83.9277),
        summary: 'Sunrise ridge hike beneath Annapurna South & Machhapuchhre.',
        hasTeaHouse: false,
      ),
    ],
  ),
  Trail(
    id: 'annapurna_circuit',
    name: 'Annapurna Circuit (Thorong La)',
    region: NepalRegion.annapurna,
    tagline: 'Cross the legendary 5,416m Thorong La pass from lush rice fields to Mustang',
    description:
        'One of the world\'s most diverse treks: journey from subtropical '
        'waterfalls in Marsyangdi valley through Tibetan-Buddhist Manang, '
        'cross Thorong La pass, and descend to sacred Muktinath.',
    difficulty: TrailDifficulty.strenuous,
    vibes: [TrailVibe.highPassChallenge, TrailVibe.classicTeaHouse],
    minDays: 12,
    maxDays: 16,
    distanceKm: 160,
    startElevationMeters: 1310,
    maxElevationMeters: 5416,
    bestSeasons: ['Spring (Mar–May)', 'Autumn (Oct–Nov)'],
    bestMonths: [3, 4, 5, 10, 11],
    permits: [
      'ACAP Permit (NPR 3,000)',
      'TIMS Card (NPR 2,000)',
    ],
    guideNote:
        'Check snow conditions at Thorong La pass in winter/early spring.',
    estimatedDailyBudgetUsd: '\$30–\$50/day',
    startHub: 'Besisahar / Chame (road from Kathmandu or Pokhara)',
    altitudeRiskNote:
        'Mandatory 2-night acclimatization at Manang (3,540m); attend HRA altitude talk.',
    highlights: [
      'Chame & Pisang alpine pine valleys',
      'Manang village & Gangapurna glacial lake',
      'Thorong La Pass (5,416m) prayer-flag crossing',
      'Muktinath Temple & Mustang desert canyon',
    ],
    waypoints: [
      TrailWaypoint(
        day: 1,
        name: 'Chame',
        elevationMeters: 2670,
        distanceKmFromStart: 18,
        location: GeoPoint(28.5535, 84.2367),
        summary: 'Trailhead town with views of Lamjung Himal & hot springs.',
      ),
      TrailWaypoint(
        day: 3,
        name: 'Upper Pisang',
        elevationMeters: 3300,
        distanceKmFromStart: 42,
        location: GeoPoint(28.6134, 84.1506),
        summary: 'Stone monastery village facing Annapurna II.',
      ),
      TrailWaypoint(
        day: 5,
        name: 'Manang',
        elevationMeters: 3540,
        distanceKmFromStart: 62,
        location: GeoPoint(28.6656, 84.0226),
        summary: 'Key acclimatization hub with Himalayan Rescue Association clinic.',
        isAcclimatizationStop: true,
        hasHealthPost: true,
      ),
      TrailWaypoint(
        day: 8,
        name: 'Thorong Phedi',
        elevationMeters: 4525,
        distanceKmFromStart: 88,
        location: GeoPoint(28.7847, 83.9562),
        summary: 'Base camp before the pre-dawn pass ascent.',
      ),
      TrailWaypoint(
        day: 9,
        name: 'Thorong La Pass',
        elevationMeters: 5416,
        distanceKmFromStart: 96,
        location: GeoPoint(28.7936, 83.9376),
        summary: 'Highest trekking pass on the classic circuit; descend to Muktinath.',
        hasTeaHouse: false,
      ),
      TrailWaypoint(
        day: 10,
        name: 'Muktinath',
        elevationMeters: 3760,
        distanceKmFromStart: 106,
        location: GeoPoint(28.8170, 83.8712),
        summary: 'Sacred Hindu & Buddhist pilgrimage site in Lower Mustang.',
      ),
    ],
  ),
  Trail(
    id: 'manaslu',
    name: 'Manaslu Circuit Trek',
    region: NepalRegion.manaslu,
    tagline: 'Wild, restricted-area Himalayan circuit around the 8th highest peak',
    description:
        'A raw, less-commercialized Himalayan expedition wrapping around Mt. Manaslu '
        '(8,163m). Cross dramatic Budhi Gandaki gorges and ancient Tibetan border '
        'villages before conquering Larkya La Pass.',
    difficulty: TrailDifficulty.strenuous,
    vibes: [TrailVibe.quietOffBeat, TrailVibe.highPassChallenge],
    minDays: 13,
    maxDays: 15,
    distanceKm: 177,
    startElevationMeters: 710,
    maxElevationMeters: 5106,
    bestSeasons: ['Spring (Mar–May)', 'Autumn (Sep–Nov)'],
    bestMonths: [3, 4, 5, 9, 10, 11],
    permits: [
      'Manaslu Restricted Area Permit (USD 75–100/week)',
      'MCAP & ACAP Permits (NPR 3,000 each)',
    ],
    guideNote:
        'Restricted Area: requires licensed guide & minimum 2 trekkers arranged via agency.',
    estimatedDailyBudgetUsd: '\$35–\$55/day + restricted permit',
    startHub: 'Machha Khola (7–8 hr jeep from Kathmandu)',
    altitudeRiskNote:
        'Acclimatize in Samagaon (3,530m) with side hike to Manaslu Base Camp or Birendra Lake.',
    highlights: [
      'Quiet trails & authentic Nubri Tibetan culture',
      'Samagaon & Pungyen Gompa alpine amphitheater',
      'Larkya La Pass (5,106m) glacial traverse',
      'Bhimtang valley pine meadows',
    ],
    waypoints: [
      TrailWaypoint(
        day: 2,
        name: 'Jagat',
        elevationMeters: 1340,
        distanceKmFromStart: 28,
        location: GeoPoint(28.3484, 84.8965),
        summary: 'Stone-paved checkpoint entering the Manaslu Conservation Area.',
      ),
      TrailWaypoint(
        day: 5,
        name: 'Namrung',
        elevationMeters: 2630,
        distanceKmFromStart: 72,
        location: GeoPoint(28.5453, 84.7235),
        summary: 'First crisp views of Ganesh Himal & Siringi Himal.',
      ),
      TrailWaypoint(
        day: 7,
        name: 'Samagaon',
        elevationMeters: 3530,
        distanceKmFromStart: 102,
        location: GeoPoint(28.5804, 84.6435),
        summary: 'Major Tibetan-heritage village below Manaslu; rest & acclimatize.',
        isAcclimatizationStop: true,
        hasHealthPost: true,
      ),
      TrailWaypoint(
        day: 10,
        name: 'Dharmasala (Larkya Phedi)',
        elevationMeters: 4460,
        distanceKmFromStart: 126,
        location: GeoPoint(28.6615, 84.5396),
        summary: 'Basic stone shelters beneath Larkya Glacier.',
      ),
      TrailWaypoint(
        day: 11,
        name: 'Larkya La Pass',
        elevationMeters: 5106,
        distanceKmFromStart: 136,
        location: GeoPoint(28.6626, 84.4774),
        summary: 'Epic pass crossing with views of Himlung & Annapurna II.',
        hasTeaHouse: false,
      ),
    ],
  ),
  Trail(
    id: 'shivapuri_chisapani',
    name: 'Shivapuri & Chisapani Rim',
    region: NepalRegion.kathmanduValley,
    tagline: 'Quick 2–3 day forest hike right from Kathmandu with Himalayan views',
    description:
        'Short on time? Escape Kathmandu\'s bustle straight into Shivapuri '
        'Nagarjun National Park. Hike pine ridges to Chisapani and Nagarkot '
        'for Langtang & Everest-range horizon panoramas.',
    difficulty: TrailDifficulty.easy,
    vibes: [TrailVibe.shortPanoramic, TrailVibe.quietOffBeat],
    minDays: 2,
    maxDays: 3,
    distanceKm: 32,
    startElevationMeters: 1450,
    maxElevationMeters: 2732,
    bestSeasons: ['Year-Round (Best Sep–May)'],
    bestMonths: [1, 2, 3, 4, 5, 9, 10, 11, 12],
    permits: ['Shivapuri Nagarjun National Park Ticket (NPR 1,000)'],
    guideNote: 'Easy weekend trek starting 30 minutes from Thamel.',
    estimatedDailyBudgetUsd: '\$20–\$35/day',
    startHub: 'Sundarijal or Budhanilkantha (Kathmandu Valley)',
    altitudeRiskNote: 'No AMS risk (max elevation 2,732m).',
    highlights: [
      'Sundarijal waterfalls & forest trail',
      'Shivapuri Peak (2,732m) ridge walk',
      'Chisapani sunrise over Langtang & Dorje Lakpa',
      'Finish at Nagarkot or Dhulikhel',
    ],
    waypoints: [
      TrailWaypoint(
        day: 1,
        name: 'Sundarijal Trailhead',
        elevationMeters: 1450,
        distanceKmFromStart: 0,
        location: GeoPoint(27.7689, 85.4242),
        summary: 'Enter Shivapuri National Park past cascading reservoirs.',
      ),
      TrailWaypoint(
        day: 1,
        name: 'Chisapani',
        elevationMeters: 2165,
        distanceKmFromStart: 15,
        location: GeoPoint(27.8266, 85.4518),
        summary: 'Hilltop Tamang settlement facing the central Himalayas.',
      ),
      TrailWaypoint(
        day: 2,
        name: 'Nagarkot Ridge',
        elevationMeters: 2175,
        distanceKmFromStart: 32,
        location: GeoPoint(27.7174, 85.5245),
        summary: 'Panoramic ridge walk through Chauki Bhanjyang to Nagarkot.',
      ),
    ],
  ),
];

const List<Destination> _destinations = [
  Destination(
    id: 'kathmandu',
    name: 'Kathmandu Valley',
    province: 'Bagmati Province',
    tagline: 'Living museum of ancient Newari courtyards, stupas & vibrant bazaars',
    description:
        'Nepal\'s historic capital blends medieval brick-and-wood architecture '
        'with bustling trekking gear streets in Thamel and serene UNESCO '
        'Buddhist and Hindu monuments across Kathmandu, Patan, and Bhaktapur.',
    category: DestinationCategory.heritage,
    elevationMeters: 1400,
    location: GeoPoint(27.7172, 85.3240),
    bestMonthsLabel: 'Oct–Dec & Mar–May',
    bestMonths: [1, 2, 3, 4, 5, 10, 11, 12],
    recommendedDays: '2–4 days',
    gettingThere: 'Tribhuvan International Airport (TIA) right in the city.',
    highlights: [
      DestinationHighlight(
        name: 'Boudhanath Stupa',
        description: 'One of the world\'s largest spherical stupas and Tibetan cultural hub.',
      ),
      DestinationHighlight(
        name: 'Swayambhunath (Monkey Temple)',
        description: 'Hilltop golden spire with sweeping valley views.',
      ),
      DestinationHighlight(
        name: 'Bhaktapur & Patan Durbar Squares',
        description: 'Intricate Newari woodcarving, pottery squares, and juju dhau curd.',
      ),
    ],
    nearbyTrailIds: ['shivapuri_chisapani', 'langtang'],
    localTip: 'Try authentic Newari khaja set in Patan or Bhaktapur before your trek.',
  ),
  Destination(
    id: 'pokhara',
    name: 'Pokhara',
    province: 'Gandaki Province',
    tagline: 'Mirror-still Phewa Lake beneath the Annapurna & Fishtail skyline',
    description:
        'Nepal\'s laid-back adventure capital sits beside Phewa Lake with '
        'jaw-dropping reflections of Machhapuchhre. It is the launchpad for '
        'Annapurna treks, paragliding, kayaking, and lakeside cafés.',
    category: DestinationCategory.adventure,
    elevationMeters: 822,
    location: GeoPoint(28.2096, 83.9856),
    bestMonthsLabel: 'Sep–May',
    bestMonths: [1, 2, 3, 4, 5, 9, 10, 11, 12],
    recommendedDays: '2–4 days',
    gettingThere: '25-min flight or 6–7 hr tourist bus/drive from Kathmandu.',
    highlights: [
      DestinationHighlight(
        name: 'Phewa Lake & Tal Barahi',
        description: 'Row wooden boats across calm waters reflecting Fishtail Peak.',
      ),
      DestinationHighlight(
        name: 'Sarangkot Sunrise',
        description: 'Dawn viewpoint & world-famous tandem paragliding takeoff.',
      ),
      DestinationHighlight(
        name: 'World Peace Pagoda (Shanti Stupa)',
        description: 'Hike or boat-and-climb above the south shore for panoramic views.',
      ),
    ],
    nearbyTrailIds: ['poon_hill', 'mardi_himal', 'abc', 'annapurna_circuit'],
    localTip: 'Stay near Lakeside North for quieter mornings and easy trailhead taxis.',
  ),
  Destination(
    id: 'chitwan',
    name: 'Chitwan National Park',
    province: 'Bagmati Province',
    tagline: 'Subtropical Terai jungle safaris for one-horned rhinos & Bengal tigers',
    description:
        'A UNESCO World Heritage wildlife sanctuary in Nepal\'s southern lowlands. '
        'Trade mountain boots for wooden canoes on the Rapti River, jeep safaris, '
        'and Tharu cultural evenings.',
    category: DestinationCategory.nature,
    elevationMeters: 150,
    location: GeoPoint(27.5291, 84.3542),
    bestMonthsLabel: 'Oct–Mar (cool & dry)',
    bestMonths: [1, 2, 3, 10, 11, 12],
    recommendedDays: '2–3 days',
    gettingThere: '20-min flight to Bharatpur or 5–6 hr drive from Kathmandu/Pokhara.',
    highlights: [
      DestinationHighlight(
        name: 'Rapti River Canoe & Jungle Walk',
        description: 'Spot gharial crocodiles, kingfishers, and bathing rhinos.',
      ),
      DestinationHighlight(
        name: 'Jeep Safari in Kasara & Sauraha',
        description: 'Explore sal forests and tall elephant grass grasslands.',
      ),
      DestinationHighlight(
        name: 'Tharu Cultural Museum',
        description: 'Learn indigenous Terai traditions and stick-dance heritage.',
      ),
    ],
    nearbyTrailIds: [],
    localTip: 'Choose ethical walking/jeep safaris over elephant rides; morning mist is magical.',
  ),
  Destination(
    id: 'lumbini',
    name: 'Lumbini',
    province: 'Lumbini Province',
    tagline: 'UNESCO Sacred Garden & birthplace of Siddhartha Gautama (Lord Buddha)',
    description:
        'A tranquil pilgrimage and architectural sanctuary in the western Terai '
        'plains featuring the Maya Devi Temple, Ashoka Pillar (249 BCE), and '
        'dozens of international Buddhist monasteries.',
    category: DestinationCategory.spiritual,
    elevationMeters: 150,
    location: GeoPoint(27.4698, 83.2757),
    bestMonthsLabel: 'Oct–Mar',
    bestMonths: [1, 2, 3, 10, 11, 12],
    recommendedDays: '1–2 days',
    gettingThere: '35-min flight to Bhairahawa (Gautam Buddha Airport) + 30 min drive.',
    highlights: [
      DestinationHighlight(
        name: 'Maya Devi Temple & Sacred Pond',
        description: 'Archaeological marker stone pinpointing Buddha\'s birthplace.',
      ),
      DestinationHighlight(
        name: 'Ashoka Pillar',
        description: 'Ancient inscribed sandstone pillar erected by Emperor Ashoka.',
      ),
      DestinationHighlight(
        name: 'International Monastic Zone',
        description: 'Rent a bicycle to tour serene monasteries built by 20+ nations.',
      ),
    ],
    nearbyTrailIds: [],
    localTip: 'Rent a bicycle or electric rickshaw early morning before midday warmth.',
  ),
  Destination(
    id: 'bandipur',
    name: 'Bandipur',
    province: 'Gandaki Province',
    tagline: 'Car-free hilltop Newari town suspended between Kathmandu & Pokhara',
    description:
        'A preserved 18th-century trading town perched on a ridge halfway '
        'between Kathmandu and Pokhara. Flagstone lanes, wooden balconies, '
        'and sweeping views of the Marsyangdi valley and Manaslu massif.',
    category: DestinationCategory.heritage,
    elevationMeters: 1030,
    location: GeoPoint(27.9378, 84.4055),
    bestMonthsLabel: 'Sep–May',
    bestMonths: [1, 2, 3, 4, 5, 9, 10, 11, 12],
    recommendedDays: '1–2 days',
    gettingThere: '20-min climb off the Kathmandu–Pokhara highway at Dumre.',
    highlights: [
      DestinationHighlight(
        name: 'Tundikhel Ridge Viewpoint',
        description: 'Wide-screen Himalayan panorama from Langtang to Dhaulagiri.',
      ),
      DestinationHighlight(
        name: 'Pedestrian Bazaar',
        description: 'Heritage slate-roofed cafés and boutique homestays.',
      ),
      DestinationHighlight(
        name: 'Siddha Gufa',
        description: 'Nepal\'s largest limestone cave accessible via a short ridge hike.',
      ),
    ],
    nearbyTrailIds: ['manaslu', 'annapurna_circuit'],
    localTip: 'Perfect overnight stop to break up the Kathmandu–Pokhara road journey.',
  ),
  Destination(
    id: 'nagarkot',
    name: 'Nagarkot',
    province: 'Bagmati Province',
    tagline: 'Closest sunrise ridge to Kathmandu with 8 of 13 Himalayan ranges visible',
    description:
        'Just 32 km east of Kathmandu, this cool pine ridge sits above morning '
        'valley mists and treats early risers to crimson light sweeping across '
        'Langtang, Gaurishankar, and distant Everest on clear autumn mornings.',
    category: DestinationCategory.mountainView,
    elevationMeters: 2175,
    location: GeoPoint(27.7174, 85.5245),
    bestMonthsLabel: 'Oct–Dec & Feb–Apr',
    bestMonths: [1, 2, 3, 4, 10, 11, 12],
    recommendedDays: '1–2 days',
    gettingThere: '1.5 hr drive from Kathmandu or Bhaktapur.',
    highlights: [
      DestinationHighlight(
        name: 'Geodetic Sunrise Tower',
        description: 'Classic dawn viewpoint over the eastern & central Himalayas.',
      ),
      DestinationHighlight(
        name: 'Changu Narayan Ridge Hike',
        description: 'Scenic 3–4 hr downhill village walk to Nepal\'s oldest Hindu temple.',
      ),
    ],
    nearbyTrailIds: ['shivapuri_chisapani'],
    localTip: 'Walk down to UNESCO-listed Changu Narayan Temple instead of driving back.',
  ),
  Destination(
    id: 'upper_mustang',
    name: 'Upper Mustang (Lo Manthang)',
    province: 'Gandaki Province',
    tagline: 'Forbidden Tibetan-plateau desert kingdom inside the Himalayan rain-shadow',
    description:
        'Beyond the Annapurnas lies a surreal canyon landscape of ochre cliffs, '
        'ancient sky caves, and the 14th-century walled city of Lo Manthang. '
        'Because it sits in the rain-shadow, it thrives even during summer monsoon!',
    category: DestinationCategory.mountainView,
    elevationMeters: 3840,
    location: GeoPoint(29.1833, 83.9570),
    bestMonthsLabel: 'May–Oct (Monsoon-proof!)',
    bestMonths: [4, 5, 6, 7, 8, 9, 10],
    recommendedDays: '5–8 days',
    gettingThere: 'Flight/drive via Pokhara & Jomsom; restricted permit required.',
    highlights: [
      DestinationHighlight(
        name: 'Walled City of Lo Manthang',
        description: 'Centuries-old mud-brick palace and vibrant monasteries.',
      ),
      DestinationHighlight(
        name: 'Chhoser Sky Caves',
        description: 'Multi-story ancient cliff dwellings carved into sheer rock.',
      ),
    ],
    nearbyTrailIds: ['annapurna_circuit'],
    localTip: 'Best summer destination in Nepal (June–August) when other trails see heavy rain.',
  ),
];

const List<SeasonMonthInfo> _seasons = [
  SeasonMonthInfo(
    monthNumber: 1,
    shortName: 'Jan',
    fullName: 'January',
    himalayaRating: SeasonRating.fair,
    citiesAndJungleRating: SeasonRating.good,
    rainShadowRating: SeasonRating.fair,
    temperatureRange: '2–17°C valleys · -15°C high passes',
    visibilityNote: 'Crystal-clear winter skies; high passes (>4,800m) can be snow-blocked.',
  ),
  SeasonMonthInfo(
    monthNumber: 2,
    shortName: 'Feb',
    fullName: 'February',
    himalayaRating: SeasonRating.good,
    citiesAndJungleRating: SeasonRating.good,
    rainShadowRating: SeasonRating.fair,
    temperatureRange: '4–20°C valleys · -10°C high camps',
    visibilityNote: 'Quiet trails, crisp mornings; lower treks (Poon Hill, Langtang) shine.',
  ),
  SeasonMonthInfo(
    monthNumber: 3,
    shortName: 'Mar',
    fullName: 'March',
    himalayaRating: SeasonRating.peak,
    citiesAndJungleRating: SeasonRating.peak,
    rainShadowRating: SeasonRating.good,
    temperatureRange: '9–25°C valleys · -5°C high passes',
    visibilityNote: 'Spring trekking opens; rhododendrons begin blooming.',
  ),
  SeasonMonthInfo(
    monthNumber: 4,
    shortName: 'Apr',
    fullName: 'April',
    himalayaRating: SeasonRating.peak,
    citiesAndJungleRating: SeasonRating.good,
    rainShadowRating: SeasonRating.peak,
    temperatureRange: '12–28°C valleys · 0°C high camps',
    visibilityNote: 'Peak blossom season, warm days, Everest expedition buzz.',
  ),
  SeasonMonthInfo(
    monthNumber: 5,
    shortName: 'May',
    fullName: 'May',
    himalayaRating: SeasonRating.good,
    citiesAndJungleRating: SeasonRating.fair,
    rainShadowRating: SeasonRating.peak,
    temperatureRange: '16–30°C valleys · pre-monsoon haze',
    visibilityNote: 'Great early mornings; Upper Mustang & high treks still pleasant.',
  ),
  SeasonMonthInfo(
    monthNumber: 6,
    shortName: 'Jun',
    fullName: 'June',
    himalayaRating: SeasonRating.monsoon,
    citiesAndJungleRating: SeasonRating.monsoon,
    rainShadowRating: SeasonRating.peak,
    temperatureRange: '20–30°C · humid afternoon showers',
    visibilityNote: 'Monsoon begins mid-month. Head to Upper Mustang or Dolpo!',
  ),
  SeasonMonthInfo(
    monthNumber: 7,
    shortName: 'Jul',
    fullName: 'July',
    himalayaRating: SeasonRating.monsoon,
    citiesAndJungleRating: SeasonRating.monsoon,
    rainShadowRating: SeasonRating.peak,
    temperatureRange: '20–29°C · lush green valleys',
    visibilityNote: 'Heavy rain & clouds in south/central Nepal; dry in Mustang.',
  ),
  SeasonMonthInfo(
    monthNumber: 8,
    shortName: 'Aug',
    fullName: 'August',
    himalayaRating: SeasonRating.monsoon,
    citiesAndJungleRating: SeasonRating.monsoon,
    rainShadowRating: SeasonRating.peak,
    temperatureRange: '20–29°C · dramatic waterfalls',
    visibilityNote: 'Late monsoon; Teej festival & rain-shadow Mustang shine.',
  ),
  SeasonMonthInfo(
    monthNumber: 9,
    shortName: 'Sep',
    fullName: 'September',
    himalayaRating: SeasonRating.good,
    citiesAndJungleRating: SeasonRating.good,
    rainShadowRating: SeasonRating.peak,
    temperatureRange: '17–28°C · rain clears mid-month',
    visibilityNote: 'Freshly washed air and emerald terraces by late September.',
  ),
  SeasonMonthInfo(
    monthNumber: 10,
    shortName: 'Oct',
    fullName: 'October',
    himalayaRating: SeasonRating.peak,
    citiesAndJungleRating: SeasonRating.peak,
    rainShadowRating: SeasonRating.peak,
    temperatureRange: '12–26°C · stable sunny days',
    visibilityNote: '#1 month across all of Nepal — Dashain/Tihar festivals & razor-sharp peaks.',
  ),
  SeasonMonthInfo(
    monthNumber: 11,
    shortName: 'Nov',
    fullName: 'November',
    himalayaRating: SeasonRating.peak,
    citiesAndJungleRating: SeasonRating.peak,
    rainShadowRating: SeasonRating.good,
    temperatureRange: '7–22°C · dry & crisp',
    visibilityNote: 'Exceptional mountain visibility with fewer crowds than October.',
  ),
  SeasonMonthInfo(
    monthNumber: 12,
    shortName: 'Dec',
    fullName: 'December',
    himalayaRating: SeasonRating.good,
    citiesAndJungleRating: SeasonRating.peak,
    rainShadowRating: SeasonRating.fair,
    temperatureRange: '3–18°C valleys · cold alpine nights',
    visibilityNote: 'Sunny, quiet low-to-mid altitude treks & ideal Chitwan weather.',
  ),
];

const List<EmergencyContact> _emergencyContacts = [
  EmergencyContact(
    id: 'tourist_police',
    title: 'Nepal Tourist Police',
    phone: '1144',
    subtitle: '24/7 multilingual tourist assistance, lost passport & safety hotline',
    availability: '24/7 Toll-Free inside Nepal',
    isUrgentSos: true,
  ),
  EmergencyContact(
    id: 'police',
    title: 'Nepal Police Emergency',
    phone: '100',
    subtitle: 'National police dispatch across all districts',
    availability: '24/7 Nationwide',
    isUrgentSos: true,
  ),
  EmergencyContact(
    id: 'ambulance',
    title: 'Nepal Ambulance Service',
    phone: '102',
    subtitle: 'Emergency medical ambulance dispatch in major valleys',
    availability: '24/7',
    isUrgentSos: true,
  ),
  EmergencyContact(
    id: 'hra_kathmandu',
    title: 'Himalayan Rescue Association (HRA)',
    phone: '+977-1-4440292',
    subtitle: 'High-altitude medical advice; seasonal aid posts at Pheriche & Manang',
    availability: 'Office & Seasonal Clinics (Spring/Autumn)',
    isUrgentSos: false,
  ),
  EmergencyContact(
    id: 'ciwec',
    title: 'CIWEC Hospital Kathmandu',
    phone: '+977-1-4524111',
    subtitle: 'Travel medicine & high-altitude evacuation coordination clinic',
    availability: '24/7 Emergency',
    isUrgentSos: false,
  ),
  EmergencyContact(
    id: 'pokhara_police',
    title: 'Tourist Police Pokhara (Lakeside)',
    phone: '+977-61-462761',
    subtitle: 'Annapurna region trekker helpdesk near Barahi Chowk',
    availability: 'Daily Support',
    isUrgentSos: false,
  ),
];

const List<AmsGuideline> _amsGuidelines = [
  AmsGuideline(
    title: 'Golden Rule: Ascend Gradually',
    description:
        'Above 3,000m, limit sleeping elevation gain to 300–500m per night and take an acclimatization rest day every 1,000m gained.',
    severity: 'Rule',
  ),
  AmsGuideline(
    title: 'Climb High, Sleep Low',
    description:
        'Short afternoon hikes up 300–400m above your lodge followed by descending to sleep help trigger safe red-blood-cell adaptation.',
    severity: 'Rule',
  ),
  AmsGuideline(
    title: 'Hydrate & Fuel (3–4L / Day)',
    description:
        'Drink 3–4 liters of water/soup daily, eat complex carbs, and avoid alcohol or sleeping pills at altitude.',
    severity: 'Rule',
  ),
  AmsGuideline(
    title: 'Mild AMS: Never Ascend With Symptoms',
    description:
        'Headache plus nausea, dizziness, fatigue, or insomnia means STOP ascending. Rest, hydrate, and descend if symptoms worsen.',
    severity: 'Mild AMS',
  ),
  AmsGuideline(
    title: 'HACE / HAPE: Immediate Descent!',
    description:
        'Loss of balance (ataxia), confusion, blue lips, bubbling cough, or extreme breathlessness at rest are life-threatening emergencies — descend IMMEDIATELY and summon evacuation.',
    severity: 'Emergency (HAPE/HACE)',
  ),
];

const List<LakeLouiseSymptom> _lakeLouiseSymptoms = [
  LakeLouiseSymptom(
    id: 'headache',
    title: '1. Headache',
    options: [
      'None at all (0)',
      'Mild headache (1)',
      'Moderate headache (2)',
      'Severe, incapacitating (3)',
    ],
  ),
  LakeLouiseSymptom(
    id: 'gi',
    title: '2. Gastrointestinal (Appetite / Nausea)',
    options: [
      'Good appetite (0)',
      'Poor appetite or mild nausea (1)',
      'Moderate nausea or vomiting (2)',
      'Severe nausea & vomiting (3)',
    ],
  ),
  LakeLouiseSymptom(
    id: 'fatigue',
    title: '3. Fatigue & Weakness',
    options: [
      'Not tired or weak (0)',
      'Mild fatigue / weakness (1)',
      'Moderate fatigue / weakness (2)',
      'Severe, unable to walk (3)',
    ],
  ),
  LakeLouiseSymptom(
    id: 'dizziness',
    title: '4. Dizziness / Lightheadedness',
    options: [
      'No dizziness (0)',
      'Mild dizziness (1)',
      'Moderate dizziness (2)',
      'Severe, incapacitating (3)',
    ],
  ),
];

const List<PackingItem> _packingItems = [
  PackingItem(id: 'p1', name: 'Passport + 4 passport-size photos (permits)', category: 'Documents', isEssential: true),
  PackingItem(id: 'p2', name: 'Travel insurance covering helicopter rescue up to 6,000m', category: 'Documents', isEssential: true),
  PackingItem(id: 'p3', name: 'NPR cash (no ATMs on most mountain trails)', category: 'Documents', isEssential: true),
  PackingItem(id: 'p4', name: 'Broken-in waterproof hiking boots + merino socks', category: 'Footwear', isEssential: true),
  PackingItem(id: 'p5', name: 'Down jacket (-10°C rated) + waterproof shell', category: 'Layers', isEssential: true),
  PackingItem(id: 'p6', name: 'Thermal base layers & fleece mid-layer', category: 'Layers', isEssential: true),
  PackingItem(id: 'p7', name: 'Water purification tablets or UV/filter bottle', category: 'Health & Gear', isEssential: true),
  PackingItem(id: 'p8', name: 'SPF 50 sunscreen, UV sunglasses & lip balm', category: 'Health & Gear', isEssential: true),
  PackingItem(id: 'p9', name: 'Headlamp + 20,000mAh power bank (cold drains batteries)', category: 'Health & Gear', isEssential: false),
  PackingItem(id: 'p10', name: 'Trekking poles & blister kit (Compeed / tape)', category: 'Health & Gear', isEssential: false),
];
