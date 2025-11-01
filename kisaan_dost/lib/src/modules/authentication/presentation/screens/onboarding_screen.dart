import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:kisaan_dost/src/core/services/routing_service/app_routes.dart';
import 'package:kisaan_dost/src/core/services/routing_service/named_routes.dart';
import 'package:kisaan_dost/src/core/theme/app_colors.dart';
import 'package:kisaan_dost/src/modules/authentication/presentation/providers/auth_provider.dart';

class OnboardingScreen extends HookConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboarding = ref.watch(authenticationProvider);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.only(
            top: 100.h,
            left: 20.w,
            right: 20.w,
            bottom: 40.h,
          ),
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.drawerGreen, Colors.green, Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: PageView.builder(
                  itemCount: onboarding.pages.length,
                  controller: onboarding.pageController,
                  onPageChanged: onboarding.setPage,
                  itemBuilder: (context, index) => Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        onboarding.pages[index]['image'],
                        height: 350.h,
                      ),
                      SizedBox(height: 30.h),
                      Text(
                        onboarding.pages[index]['title'],
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 24.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        onboarding.pages[index]['subtitle'],
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: AppColors.primaryGreen,
                          fontSize: 16.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (onboarding.isLastPage) {
                          AppRouterGo.pushReplacement(homeScreen);
                        } else {
                          onboarding.nextPage();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryGreen,
                        minimumSize: Size(double.infinity, 50.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        onboarding.isLastPage ? "شروع کریں" : "اگلا",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      //  async {
                      //   final isLoggedIn = await AuthHandler.ref.isLoggedIn;
                      //   if (isLoggedIn) {
                      //     AppRouterGo.pushReplacement(dashboardScreen);
                      //   } else {
                      //     onboarding.setPage(onboarding.pages.length - 1);
                      //     onboarding.pageController.jumpToPage(
                      //       onboarding.pages.length - 1,
                      //     );
                      //   }
                      // },
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50.h),
                        side: const BorderSide(color: AppColors.primaryGreen),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        "نظر انداز کریں",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: AppColors.primaryGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
