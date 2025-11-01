import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:kisaan_dost/src/modules/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:kisaan_dost/src/modules/dashboard/presentation/widgets/build_nav_icon.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(dashboardController);
    return Scaffold(
      backgroundColor: const Color(0xffF1F3F8),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 4,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 60, // ✅ fixed height to prevent overflow
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildNavIcon(
                index: 0,
                selectedIcon: Icons.person,
                unselectedIcon: Icons.person_outline,
                ref: ref,
              ),
              buildNavIcon(
                index: 1,
                selectedIcon: Icons.groups,
                unselectedIcon: Icons.groups_outlined,
                ref: ref,
              ),
              //const SizedBox(width: 50), // space for FAB
              buildNavIcon(
                index: 2,
                selectedIcon: Icons.agriculture,
                unselectedIcon: Icons.agriculture_outlined,
                ref: ref,
              ),
            ],
          ),
        ),
      ),

      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.green.shade700,
      //   elevation: 3,
      //   shape: const CircleBorder(),
      //   onPressed: () => dashboard.onItemTapped(2),
      //   child: Icon(
      //     dashboard.selectedIndex == 2 ? Icons.add : Icons.add_outlined,
      //     color: Colors.white,
      //     size: 30,
      //   ),
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: dashboard.dashboardScreens[dashboard.selectedIndex],
    );
  }
}
