import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:kisaan_dost/src/modules/dashboard/presentation/providers/dashboard_provider.dart';

Widget buildNavIcon({
  required int index,
  required IconData selectedIcon,
  required IconData unselectedIcon,
  required WidgetRef ref,
}) {
  final dashboard = ref.watch(dashboardController);
  final isSelected = dashboard.selectedIndex == index;

  return Expanded(
    child: InkWell(
      onTap: () => dashboard.onItemTapped(index),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.only(top: 6, bottom: 4), // ✅ tighter layout
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              margin: const EdgeInsets.only(bottom: 2),
              child: Icon(
                isSelected ? selectedIcon : unselectedIcon,
                color: isSelected ? Colors.green.shade700 : Colors.grey,
                size: isSelected ? 26 : 24, // ✅ slightly smaller difference
              ),
            ),
            Text(
              _getLabel(index),
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? Colors.green.shade800 : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

String _getLabel(int index) {
  switch (index) {
    case 0:
      return "آپ";
    case 1:
      return "کمیونٹی";
    case 2:
      return "درج کریں";
    case 3:
      return "آپ کی فصلیں";
    case 4:
      return "پروفائل";
    default:
      return "";
  }
}
