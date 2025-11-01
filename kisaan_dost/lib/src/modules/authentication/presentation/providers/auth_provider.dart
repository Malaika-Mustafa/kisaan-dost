import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:kisaan_dost/src/core/handlers/auth_handler.dart';
import 'package:kisaan_dost/src/core/services/routing_service/app_routes.dart';
import 'package:kisaan_dost/src/core/services/routing_service/named_routes.dart';

final authenticationProvider = ChangeNotifierProvider.autoDispose(
  (ref) => AuthenticationProvider(),
);

class AuthenticationProvider extends ChangeNotifier
//  with Buffers
{
  final PageController pageController = PageController();
  int currentPage = 0;

  final List<Map<String, dynamic>> pages = [
    {
      "image": 'assets/images/onboard_1.svg',
      "title": 'کاشتکاری کے لیے مفید مشورے',
      "subtitle":
          'Make Smart Decisions! Set clear timelines for projects and celebrate your achievements!',
    },
    {
      "image": 'assets/images/onboard_2.svg',
      "title": 'کاشتکار کمیونٹی کے لیے معاون',
      "subtitle":
          'Stay Balanced! Track your workload and maintain a healthy stress level with ease.',
    },
    {
      "image": 'assets/images/onboard_3.svg',
      "title": 'مصنوعات کے بہترین سودے',
      "subtitle":
          'Your Journey Starts Here! Earn achievement badges as you conquer your tasks. Let’s get started!',
    },
    {
      "image": 'assets/images/onboard_4.svg',
      "title": 'بیماریوں کی فوری تشخیصs',
      "subtitle":
          'Increase your work management & career development radically',
    },
  ];

  bool get isLastPage => currentPage == pages.length - 1;

  void setPage(int index) {
    currentPage = index;
    notifyListeners();
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void previousPage() {
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // final SigninUseCase _signinUseCase = SigninUseCase(
  //   locator<AuthRepositoryIml>(),
  // );
  // final LogoutUsecase _logOutUseCase = LogoutUsecase(
  //   locator<AuthRepositoryIml>(),
  // );

  // SignInDto? signinData;
  // LogOutDto? logOutData;

  // Future<void> signIn(SignInEntity entity) async {
  //   await executeAPI(
  //     apiEndPoint: ApiRoutes.signIn,
  //     isAuth: true,
  //     onUnAuthPrompt: true,
  //     onSuccess: () async {
  //       signinData = await _signinUseCase.execute(entity);
  //       _sigInCallback(signinData, true);
  //     },
  //   );
  // }

  // Future<void> logOut() async {
  //   await executeAPI(
  //     apiEndPoint: ApiRoutes.logout,
  //     onSuccess: () async {
  //       logOutData = await _logOutUseCase.execute();
  //       AuthHandler.ref.logout();
  //     },
  //     onFinally: () async {
  //       LoadingOverlay.hide();
  //     },
  //   );
  // }

  // _sigInCallback(SignInDto? data, bool isAuth) {
  //   AuthHandler.ref.resetAuth();
  //   AuthHandler.ref.storeToken(data?.user?.token, isAuth);
  //   AuthHandler.ref.setupUser(data?.user, isAuth);

  //   // AppRouter.pushReplacement(DashboardScreen);
  //   AppRouterGo.pushReplacement(dashboardScreen);
  // }
}
