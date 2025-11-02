import 'package:go_router/go_router.dart';
import 'package:kisaan_dost/src/core/utils/app_exports.dart';
import 'package:kisaan_dost/src/modules/authentication/presentation/screens/home_screen.dart';
import 'package:kisaan_dost/src/modules/authentication/presentation/screens/language_selection_screen.dart';
import 'package:kisaan_dost/src/modules/authentication/presentation/screens/onboarding_screen.dart';
import 'package:kisaan_dost/src/modules/authentication/presentation/screens/splash_screen.dart';
import 'package:kisaan_dost/src/modules/community/pesentation/screens/create_post_screen.dart';
import 'package:kisaan_dost/src/modules/community/pesentation/screens/post_detail_screen.dart';
import 'package:kisaan_dost/src/modules/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:kisaan_dost/src/modules/finance/presentation/screens/finance_list_screen.dart';

class AppRouterGo {
  static BuildContext get context =>
      appRouter.routerDelegate.navigatorKey.currentContext!;

  static final appRouter = GoRouter(
    routes: [
      GoRoute(
        path: splashScreen,
        builder: (context, state) {
          return SplashScreen();
        },
      ),
      GoRoute(
        path: languageSelectionScreen,
        builder: (context, state) {
          return const LanguageSelectionScreen();
        },
      ),
      GoRoute(
        path: onboardingScreen,
        builder: (context, state) {
          return const OnboardingScreen();
        },
      ),
      GoRoute(
        path: dashboard,
        builder: (context, state) {
          return const DashboardScreen();
        },
      ),
      GoRoute(
        path: createPost,
        builder: (context, state) {
          return const CreatePostScreen();
        },
      ),
      GoRoute(
        path: finance,
        builder: (context, state) {
          return FinanceListScreen();
        },
      ),
    ],
  );
  static void back() {
    if (context.canPop()) {
      context.pop();
    }
  }

  static push(
    location, {
    Map<String, dynamic>? extra,
    Future<void> Function()? onThen,
  }) {
    context.push(location, extra: extra).then((value) {
      onThen?.call();
    });
  }

  static pushRemoveUntil(location) {
    context.go(location);
  }

  static pushReplacement(location) {
    context.replace(location);
  }
}
