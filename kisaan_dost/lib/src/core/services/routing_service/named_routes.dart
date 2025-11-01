import 'package:go_router/go_router.dart';
import 'package:kisaan_dost/src/core/utils/app_exports.dart';

class AppRouterGo {
  static BuildContext get context =>
      appRouter.routerDelegate.navigatorKey.currentContext!;

  static final appRouter = GoRouter(
    routes: [
      GoRoute(
        path: splashScreen,
        builder: (context, state) {
          //returns Splash Screen Widget
          return const Placeholder();
        },
      ),
    ],
  );
}
