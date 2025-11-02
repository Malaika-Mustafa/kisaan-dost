import 'package:flutter/material.dart';
import 'package:hooks_riverpod/legacy.dart';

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
      "image": 'assets/images/farming-advice.jpg',
      "title": 'کاشتکاری کے لیے مفید مشورے',
    },
    {
      "image": 'assets/images/farming-community.jpg',
      "title": 'کاشتکار کمیونٹی کے لیے معاون',
    },

    {
      "image": 'assets/images/crop-disease.jpg',
      "title": 'بیماریوں کی فوری تشخیص',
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
