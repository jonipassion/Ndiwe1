import 'package:material_ui/material_ui.dart';
import '../../core/theme/ndiwe_theme.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NdiweColors.deepPlum,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.workspace_premium, color: NdiweColors.gold),
                  SizedBox(width: 8),
                  Text(
                    'Harare First-400 Launch',
                    style: TextStyle(
                      color: NdiweColors.gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                '200 women join first with 3 months free Premium. Men onboard via waitlist to keep the community balanced.',
                style: TextStyle(color: Colors.white, height: 1.4),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 42,
                  color: NdiweColors.coralRose,
                ),
                SizedBox(height: 12),
                Text(
                  'No matches yet',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: NdiweColors.deepPlum,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'When you and someone in Harare both like each other, they will appear here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: NdiweColors.mutedInk),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
