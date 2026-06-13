import 'dart:io';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import 'package:provider/provider.dart';

// Import our split files
import 'sync_manager.dart';
import 'views/home.dart';
import 'views/albums.dart';
import 'views/settings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Determine if we are on a desktop platform
  bool isDesktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;

  // 2. Initialize Window Manager for Desktop only
  if (isDesktop) {
    await windowManager.ensureInitialized();
    WindowOptions windowOptions = const WindowOptions(
      size: Size(1000, 700),
      minimumSize: Size(800, 600),
      center: true,
      backgroundColor: Colors.transparent,
      skipTaskbar: false,
      titleBarStyle: TitleBarStyle.normal,
      title: 'Cloud Album',
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }

  runApp(
    // Setup Provider for Sync Logic so all screens can access it
    ChangeNotifierProvider(
      create: (context) =>
          SyncManager()..syncWithServer(), // Auto-sync on startup
      child: const CloudAlbumApp(),
    ),
  );
}

class CloudAlbumApp extends StatelessWidget {
  const CloudAlbumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cloud Album App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness:
              Brightness.dark, // Defaulting to dark mode for gallery apps
        ),
        useMaterial3: true,
      ),
      home: const ResponsiveNavigationShell(),
    );
  }
}

class ResponsiveNavigationShell extends StatefulWidget {
  const ResponsiveNavigationShell({super.key});

  @override
  State<ResponsiveNavigationShell> createState() =>
      _ResponsiveNavigationShellState();
}

class _ResponsiveNavigationShellState extends State<ResponsiveNavigationShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeTimelineView(),
    const AlbumsView(),
    const SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;

    // DESKTOP UI: Uses a side NavigationRail
    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _currentIndex,
              onDestinationSelected: (int index) {
                setState(() => _currentIndex = index);
              },
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.photo_library_outlined),
                  selectedIcon: Icon(Icons.photo_library),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.collections_outlined),
                  selectedIcon: Icon(Icons.collections),
                  label: Text('Albums'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: Text('Settings'),
                ),
              ],
            ),
            const VerticalDivider(thickness: 1, width: 1),
            // The currently selected page
            Expanded(child: _pages[_currentIndex]),
          ],
        ),
      );
    }

    // MOBILE UI: Uses a BottomNavigationBar
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.collections_outlined),
            selectedIcon: Icon(Icons.collections),
            label: 'Albums',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
