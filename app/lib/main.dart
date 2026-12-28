import 'package:material_ui/material_ui.dart';
import 'core/config/supabase_config.dart';
import 'core/theme/ndiwe_theme.dart';
import 'features/shell/ndiwe_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initializeIfConfigured();
  runApp(const NdiweApp());
}

class NdiweApp extends StatelessWidget {
  const NdiweApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ndiwe',
      debugShowCheckedModeBanner: false,
      theme: NdiweTheme.light,
      home: const NdiweShell(),
    );
  }
}
