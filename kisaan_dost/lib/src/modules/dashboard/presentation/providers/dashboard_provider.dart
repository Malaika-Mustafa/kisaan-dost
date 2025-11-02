import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:kisaan_dost/src/core/utils/buffers.dart';
import 'package:kisaan_dost/src/modules/authentication/presentation/screens/home_screen.dart';
import 'package:kisaan_dost/src/modules/community/pesentation/screens/posts_screen.dart';
import 'package:kisaan_dost/src/modules/crop_analysis/presentation/screens/crop_analysis_screen.dart';
import 'package:kisaan_dost/src/modules/finance/presentation/screens/finance_list_screen.dart';
import 'package:kisaan_dost/src/modules/weather_intelligence/presentation/screens/weather_screen.dart';

final dashboardController = ChangeNotifierProvider.autoDispose(
  (ref) => DashboardProvider(),
);

class DashboardProvider extends ChangeNotifier with Buffers {
  int selectedIndex = 0;

  List<Widget> dashboardScreens = <Widget>[
    FinanceListScreen(),
    const CommunityPostsScreen(),
    const CropAnalysisScreen(),
    const WeatherPage(),
  ];

  void onItemTapped(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  bool isSelected(int index) {
    return selectedIndex == index;
  }
}
