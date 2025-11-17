import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import 'wanderer_home_screen.dart';
import 'walker_home_screen.dart';
import 'notifications_screen.dart';
import '../../../profile/presentation/screens/view_profile_screen.dart';
import '../widgets/bottom_nav_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  late String _userRole;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _userRole = StorageService.getUserRole() ?? 'WANDERER';
    _initializeScreens();
  }

  void _initializeScreens() {
    final homeScreen = _userRole == 'WALKER' 
        ? const WalkerHomeScreen() 
        : const WandererHomeScreen();
    
    _screens = [
      homeScreen,
      const NotificationsScreen(),
      const ViewProfileScreen(),
    ];
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
