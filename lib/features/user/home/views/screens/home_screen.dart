import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pulse_care/core/app_route/route_names.dart';
import 'package:pulse_care/core/cache/cache_helper.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';
import 'package:pulse_care/core/utilies/extensions/app_extensions.dart';
import 'package:pulse_care/features/user/alarms/view_models/cubit/notifications_cubit.dart';
import 'package:pulse_care/features/user/alarms/views/screens/alarms_screen.dart';
import 'package:pulse_care/features/user/dashboard/view_models/cubit/ecg_history_cubit.dart';
import 'package:pulse_care/features/user/dashboard/view_models/cubit/ecg_tips_cubit.dart';
import 'package:pulse_care/features/user/dashboard/views/screens/dashboard_screen.dart';
import 'package:pulse_care/features/user/ecg_history/views/screens/ecg_history_screen.dart';
import 'package:pulse_care/features/user/settings/view_models/cubit/emergency_contacts_cubit.dart';
import 'package:pulse_care/features/user/settings/views/screens/settings_screen.dart';
import 'package:pulse_care/features/user/trends_history/views/screens/trends_history_screen.dart';

const Color primaryGreen = Color(0xFF1B4332);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFF6FDF9),
        body: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => EcgHistoryCubit()..getEcgRecords(),
            ),
            BlocProvider(
              create: (context) => EcgTipsCubit(),
            ),
            BlocProvider(
              create: (context) => EmergencyContactsCubit(),
            ),
            BlocProvider(
              create: (context) => NotificationsCubit(),
            ),
          ],
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good Morning, ${getIt<CacheHelper>().getUserModel()?.fullName ?? "User"} 👋',
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            'Tuesday, January 27',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const EcgHistoryScreen()),
                        ),
                        child: Stack(
                          children: [
                            const Icon(Icons.history, size: 28),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    children: [
                      DashboardScreen(),
                      const TrendsHistoryScreen(),
                      const AlertsScreenContent(),
                      const SettingsScreen(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
          selectedItemColor: primaryGreen,
          unselectedItemColor: Colors.black54,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.show_chart), label: 'Trends'),
            BottomNavigationBarItem(
                icon: Icon(Icons.notifications), label: 'Alerts'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.pushScreen(RouteNames.chatbotScreen);
          },
          backgroundColor: AppColors.kPrimaryColor,
          child: const Icon(Icons.rocket, color: Colors.white),
        ));
  }
}
