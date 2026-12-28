import 'package:material_ui/material_ui.dart';
import '../../core/theme/ndiwe_theme.dart';

class _SampleProfile {
  final String name;
  final int age;
  final String suburb;
  final String distanceBand;
  final String intention;
  final String bio;

  const _SampleProfile({
    required this.name,
    required this.age,
    required this.suburb,
    required this.distanceBand,
    required this.intention,
    required this.bio,
  });
}

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  static const int _dailyProfileCap = 20;
  static const int _dailyLikeCap = 10;

  static const List<_SampleProfile> _samples = [
    _SampleProfile(
      name: 'Tendai',
      age: 26,
      suburb: 'Avondale, Harare',
      distanceBand: '~2 km away',
      intention: 'Serious relationship',
      bio: 'Pharmacist who enjoys quiet Sunday coffee, gospel jazz, and honest conversations.',
    ),
    _SampleProfile(
      name: 'Chido',
      age: 24,
      suburb: 'Mt Pleasant, Harare',
      distanceBand: '~4 km away',
      intention: 'Dating with intention',
      bio: 'Book lover, weekend market regular, looking for someone kind and consistent.',
    ),
    _SampleProfile(
      name: 'Rudo',
      age: 28,
      suburb: 'Borrowdale, Harare',
      distanceBand: '~7 km away',
      intention: 'Long-term partner',
      bio: 'Building a small design studio. Family-oriented and always up for good sadza.',
    ),
  ];

  int _index = 0;
  int _profilesViewed = 0;
  int _likesUsed = 0;

  void _act({required bool liked}) {
    if (_profilesViewed >= _dailyProfileCap) return;
    if (liked && _likesUsed >= _dailyLikeCap) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Daily limit reached: 10 likes/day keeps matches intentional.'),
        ),
      );
      return;
    }

    setState(() {
      _profilesViewed++;
      if (liked) _likesUsed++;
      _index++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final likesLeft = _dailyLikeCap - _likesUsed;
    final hasCards = _index < _samples.length && _profilesViewed < _dailyProfileCap;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: NdiweColors.deepPlum.withValues(alpha: 0.08),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Harare • 18+',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: NdiweColors.deepPlum,
                  ),
                ),
                Text(
                  '$_profilesViewed/$_dailyProfileCap viewed • $likesLeft likes left',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: NdiweColors.mutedInk,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: hasCards
                ? _buildProfileCard(_samples[_index])
                : _buildEmptyDeck(),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(_SampleProfile profile) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [NdiweColors.deepPlum, NdiweColors.coralRose],
                  ),
                ),
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${profile.distanceBand} • ${profile.suburb}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${profile.name}, ${profile.age}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: NdiweColors.gold,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            profile.intention,
                            style: const TextStyle(
                              color: NdiweColors.ink,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              profile.bio,
              style: const TextStyle(
                fontSize: 15,
                height: 1.4,
                color: NdiweColors.ink,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _act(liked: false),
                    icon: const Icon(Icons.close),
                    label: const Text('Pass'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: NdiweColors.mutedInk,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _act(liked: true),
                    icon: const Icon(Icons.favorite),
                    label: const Text('Like'),
                    style: FilledButton.styleFrom(
                      backgroundColor: NdiweColors.coralRose,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyDeck() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.spa_outlined,
              size: 48,
              color: NdiweColors.deepPlum,
            ),
            const SizedBox(height: 12),
            const Text(
              'You are caught up for now',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: NdiweColors.deepPlum,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ndiwe paces discovery to 20 profiles and 10 likes a day so every connection stays real.',
              textAlign: TextAlign.center,
              style: TextStyle(color: NdiweColors.mutedInk),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => setState(() => _index = 0),
              child: const Text('Preview sample cards again'),
            ),
          ],
        ),
      ),
    );
  }
}
