import 'package:material_ui/material_ui.dart';
import '../../core/theme/ndiwe_theme.dart';
import '../chats/chats_screen.dart';
import '../discover/discover_screen.dart';
import '../matches/matches_screen.dart';
import '../profile/profile_screen.dart';

class NdiweShell extends StatefulWidget {
  const NdiweShell({super.key});

  @override
  State<NdiweShell> createState() => _NdiweShellState();
}

class _NdiweShellState extends State<NdiweShell> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    DiscoverScreen(),
    MatchesScreen(),
    ChatsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Text(
              'Ndiwe',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 22,
                color: NdiweColors.deepPlum,
              ),
            ),
            SizedBox(width: 8),
            Text(
              "It's You",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: NdiweColors.coralRose,
              ),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Matches',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
