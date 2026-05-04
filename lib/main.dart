import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'pages/home_page.dart';
import 'pages/vendi_page.dart';
import 'pages/my_books_page.dart';
import 'widgets/app_sidebar.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookBoard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _pages = [
    const HomePage(),
    const VendiPage(),
    const MyBooksPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isDesktop = constraints.maxWidth > 900;

        return Scaffold(
          key: _scaffoldKey,
          endDrawer: isDesktop
              ? null
              : AppSidebar(
                  selectedIndex: _selectedIndex,
                  onItemSelected: _onItemTapped,
                  onClose: () => Navigator.pop(context),
                ),
          body: Row(
            children: [
              // Main Content Area
              Expanded(
                child: Column(
                  children: [
                    _buildAppBar(isDesktop),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _pages[_selectedIndex],
                      ),
                    ),
                  ],
                ),
              ),
              // Desktop Sidebar (Always visible on the right)
              if (isDesktop)
                AppSidebar(
                  selectedIndex: _selectedIndex,
                  onItemSelected: _onItemTapped,
                  onClose: () {},
                  isDesktop: true,
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAppBar(bool isDesktop) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (!isDesktop) ...[
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              const Text(
                'BookBoard',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
              ),
            ],
            const Spacer(),
            if (!isDesktop)
              IconButton(
                icon: const Icon(Icons.menu_rounded),
                onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
          ],
        ),
      ),
    );
  }
}
