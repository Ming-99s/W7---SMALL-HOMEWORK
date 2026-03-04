import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nested/nested.dart';
import 'package:week6/data/repositories/history/history_repository.dart';
import 'package:week6/data/repositories/songs/song_repository.dart';
import 'package:week6/ui/screens/home/view_model/home_view_model.dart';
import 'package:week6/ui/screens/home/widget/home_content.dart';
import 'package:week6/ui/screens/library/view_model/library_view_model.dart';
import 'package:week6/ui/states/player_state.dart';
import 'ui/screens/favorite/favorite_screen.dart';
import 'ui/screens/library/widget/library_content.dart';
import 'ui/screens/settings/settings_screen.dart';
import 'ui/states/settings_state.dart';
import 'ui/theme/theme.dart';

///
/// Launch the application with the given list of providers
///
void mainCommon(List<SingleChildWidget> providers) {
  runApp(
    MultiProvider(
      providers: providers,
      child: MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 1;

  final List<Widget> _pages = [
    ChangeNotifierProvider(
      create: (context) {
        final LibraryViewModel vm = LibraryViewModel(
          historyRepository: context.read<HistoryRepository>(),
          songRepository: context.read<SongRepository>(),
          settingsState: context.read<AppSettingsState>(),
          playerState: context.read<PlayerState>(),
        );
        vm.init();
        return vm;
      },
      child: const LibraryScreen(),
    ),
    ChangeNotifierProvider(
      create: (context) {
        final HomeViewModel vm = HomeViewModel(
          historyRepository: context.read<HistoryRepository>(),
          settingsState: context.read<AppSettingsState>(),
          playerState: context.read<PlayerState>(),
        );
        vm.init();
        return vm;
      },
      child: const HomeContent(),
    ),
    FavoriteScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // 1- Get the globbal settings state
    AppSettingsState settingsState = context.read<AppSettingsState>();
    PlayerState playerState = context.watch<PlayerState>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        floatingActionButton:            
          GestureDetector(
            onTap: playerState.stop,
            child: Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 1),
                    blurRadius: 3,
                    color: AppColors.iconNormal,
                  ),
                ],
              ),
              child: Icon(playerState.icon),
            ),
          ),
        body: _pages[_currentIndex],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          unselectedItemColor: settingsState.theme.backgroundColor,
          selectedItemColor: settingsState.theme.color,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.library_music),
              label: 'Library',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.heart_broken),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
