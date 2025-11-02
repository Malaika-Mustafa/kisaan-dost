import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildNavIcon(
                index: 0,
                selectedIcon: FontAwesomeIcons.user,

                ref: ref,
              ),
              buildNavIcon(
                index: 1,
                selectedIcon: FontAwesomeIcons.userGroup,

                ref: ref,
              ),

              buildNavIcon(
                index: 2,
                selectedIcon: FontAwesomeIcons.leaf,
                ref: ref,
              ),

              buildNavIcon(
                index: 3,
                selectedIcon: FontAwesomeIcons.cloud,
                ref: ref,
              ),
            ],
          ),
        ),
      ),

      body: dashboard.dashboardScreens[dashboard.selectedIndex],
    );
  }
}
