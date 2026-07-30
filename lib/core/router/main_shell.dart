import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../widgets/desktop_sidebar.dart';
import '../widgets/keyboard_shortcuts_wrapper.dart';
import '../../features/player/presentation/widgets/mini_player_widget.dart';

class MainShellScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShellScreen({
    super.key,
    required this.navigationShell,
  });

  void _onTapNavigationItem(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isDesktop = mediaQuery.size.width >= 1000;

    return KeyboardShortcutsWrapper(
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: isDesktop
            ? Row(
                children: [
                  // 1. Left Desktop Sidebar Navigation
                  DesktopSidebar(
                    currentIndex: navigationShell.currentIndex,
                    onSelectTab: _onTapNavigationItem,
                  ),

                  // 2. Main Content Area with Suspended Floating Mini Player
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: navigationShell,
                        ),
                        const Positioned(
                          left: 24,
                          right: 24,
                          bottom: 24,
                          child: MiniPlayerWidget(),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Stack(
                children: [
                  // Mobile Screen Body
                  Positioned.fill(
                    child: navigationShell,
                  ),

                  // Mobile Floating Mini Player Overlay
                  const Positioned(
                    left: 12,
                    right: 12,
                    bottom: 84,
                    child: MiniPlayerWidget(),
                  ),
                ],
              ),
        bottomNavigationBar: isDesktop
            ? null
            : Container(
                decoration: const BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  border: Border(
                    top: BorderSide(
                      color: AppColors.glassBorderDark,
                      width: 1,
                    ),
                  ),
                ),
                child: BottomNavigationBar(
                  currentIndex: navigationShell.currentIndex,
                  onTap: _onTapNavigationItem,
                  backgroundColor: Colors.transparent,
                  selectedItemColor: AppColors.primary,
                  unselectedItemColor: AppColors.textMuted,
                  showSelectedLabels: true,
                  showUnselectedLabels: true,
                  type: BottomNavigationBarType.fixed,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home_filled),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.search_rounded),
                      label: 'Search',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.library_music_rounded),
                      label: 'Library',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.download_done_rounded),
                      label: 'Downloads',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person_rounded),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
