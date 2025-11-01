import 'package:kisaan_dost/src/core/utils/app_exports.dart';
import 'package:kisaan_dost/l10n/S.dart';
import 'package:kisaan_dost/src/core/providers/locale_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Make sure Urdu is always selected
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('languageCode', 'ur');
  //final prefs = await SharedPreferences.getInstance();

  //final localeCode = prefs.getString('languageCode') ?? 'en';
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.white,
    ),
  );
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((value) async {
    runApp(ProviderScope(child: MyApp()));
  });
}

class MyApp extends ConsumerWidget with AppSize {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //  final locale = ref.watch(localeProvider);

    return ScreenUtilInit(
      designSize: const Size(390, 864),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return MaterialApp.router(
          locale: const Locale('ur'), // force Urdu
          supportedLocales: const [Locale('ur')], // only Urdu supported
          // locale: locale,
          // supportedLocales: S.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouterGo.appRouter,
          title: AppStrings.kisaanDost,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.noScaling),
              child: Directionality(
                textDirection: TextDirection.rtl, //Urdu is right-to-left
                child: child!,
              ),
            );
          },
        );
      },
    );
  }
}
