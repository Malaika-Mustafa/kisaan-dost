import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kisaan_dost/src/core/providers/locale_provider.dart';
import 'package:kisaan_dost/src/core/utils/app_exports.dart';
import 'language_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

final List<LanguageOption> languages = [
  LanguageOption(
    name: "اردو",
    subtitle: "کسانوں کی زبان میں کاشتکاری",
    locale: const Locale('ur'),
    nativeName: "Urdu",
  ),
];

class LanguageSelectionScreen extends ConsumerWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(localeProvider.notifier);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifier.setLocale(const Locale('ur'));
    });

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      FaIcon(
                        FontAwesomeIcons.leaf,
                        size: 30.0,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "سلام!",
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.drawerGreen,
                            ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "کسان کا ساتھی، خوشحالی کا راستہ — کسان دوست!",
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.drawerGreen,
                            ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                // Urdu language card
                InkWell(
                  onTap: () => notifier.setLocale(const Locale('ur')),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      border: Border.all(color: Colors.green, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "اردو",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.secondaryGreen,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "کسانوں کی زبان میں کاشتکاری",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.drawerGreen,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 25,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () =>
                      AppRouterGo.pushReplacement(onboardingScreen),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondaryGreen,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "تصدیق کریں",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text.rich(
                  TextSpan(
                    text: "    میں نے ",
                    children: [
                      TextSpan(
                        text: "شرائط",
                        style: TextStyle(color: AppColors.drawerGreen),
                      ),
                      TextSpan(text: " اور "),
                      TextSpan(
                        text: "رازداری کی پالیسی",
                        style: TextStyle(color: AppColors.drawerGreen),
                      ),
                      TextSpan(text: " قبول کی ہیں۔"),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
