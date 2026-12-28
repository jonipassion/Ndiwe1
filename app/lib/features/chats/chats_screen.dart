import 'package:material_ui/material_ui.dart';
import '../../core/theme/ndiwe_theme.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: NdiweColors.coralRose.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: NdiweColors.coralRose.withValues(alpha: 0.35),
            ),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.verified_user_outlined, color: NdiweColors.deepPlum),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ndiwe Intro • Safe Space',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: NdiweColors.deepPlum,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Let Love Lead. Real people, real intentions. Phone numbers, links, and money talk are blocked in bios and first messages.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: NdiweColors.ink,
                      ),
                    ),
                  ],
                ),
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
                  Icons.chat_bubble_outline,
                  size: 40,
                  color: NdiweColors.deepPlum,
                ),
                SizedBox(height: 12),
                Text(
                  'Your conversations will live here',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: NdiweColors.deepPlum,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Start a thoughtful conversation once you match.',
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
