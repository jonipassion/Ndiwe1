import 'package:material_ui/material_ui.dart';
import '../../core/config/supabase_config.dart';
import '../../core/theme/ndiwe_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _discreetNotifications = true;

  void _showEcoCashSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: NdiweColors.warmCream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return const Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.workspace_premium, color: NdiweColors.gold),
                  SizedBox(width: 8),
                  Text(
                    'Ndiwe Premium via EcoCash',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: NdiweColors.deepPlum,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'Plans: \$3 • \$5 • \$12 (3 months)',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: NdiweColors.ink,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Duplicate EcoCash TxIDs are blocked automatically. Manual approvals run daily at 8am, 1pm, 6pm, and 9pm.',
                style: TextStyle(height: 1.4, color: NdiweColors.mutedInk),
              ),
              SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: NdiweColors.deepPlum,
                  child: Icon(Icons.person, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Guest Preview',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: NdiweColors.deepPlum,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        SupabaseConfig.isConfigured
                            ? 'Supabase connected • Phone OTP next'
                            : 'Offline preview • Add GitHub Secrets for Supabase',
                        style: const TextStyle(
                          fontSize: 12,
                          color: NdiweColors.mutedInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                value: _discreetNotifications,
                activeThumbColor: NdiweColors.deepPlum,
                title: const Text(
                  'Discreet notifications',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Hide names and message previews on lock screen',
                ),
                onChanged: (value) {
                  setState(() => _discreetNotifications = value);
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(
                  Icons.payments_outlined,
                  color: NdiweColors.deepPlum,
                ),
                title: const Text(
                  'EcoCash Premium',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('\$3 / \$5 / \$12 for 3m • Approval windows'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _showEcoCashSheet,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
