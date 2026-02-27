import 'package:toast/toast.dart';

import '../utils/app_imports/app_imports.dart';
import '../utils/constants/app_constants.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  var country = storageBox.read(StorageConstants.langCountry) ?? 'US'; // 'US'
  var lang = storageBox.read(StorageConstants.langCode) ?? 'en'; // 'French'

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    langController.changeLanguage(lang, country);

    // Set the theme mode based on saved preference
    bool isDarkMode = storageBox.read('isDarkMode') ?? false;
    Get.changeThemeMode(isDarkMode ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('build - MyApp');
    ToastContext().init(context);

    // Load saved theme preference
    bool isDarkMode = storageBox.read('isDarkMode') ?? false;

    return AppAnnotatedRegionWidget(
      child: GetMaterialApp(
        translations: LocalizationModel(),
        locale: Locale(lang.toString(), country.toString()),
        fallbackLocale: Locale(lang.toString(), country.toString()),
        useInheritedMediaQuery: false,
        debugShowCheckedModeBanner: false,
        initialRoute: AppPages.initialRoute,
        title: "Cruz drive",
        getPages: AppPages.routes,
        themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
        theme: ThemeData(
          brightness: Brightness.light,
          primaryColor: AppColors.PRIMARY_COLOR,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(
            backgroundColor: AppColors.PRIMARY_COLOR,
            foregroundColor: Colors.white,
            iconTheme: IconThemeData(color: Colors.white),
          ),
          textTheme: TextTheme(
              titleMedium: TextStyle(
            color: AppColors.DARK_SECONDARY_COLOR, // define in AppColors
            fontSize: 16,
            fontWeight: FontWeight.w500,
          )),
          colorScheme: ColorScheme.light(
            primary: AppColors.PRIMARY_COLOR,
            secondary: AppColors.SECONDARY_COLOR, // define in AppColors
            background: Colors.white,
            onPrimary: Colors.white,
            onSecondary: Colors.black,
          ),
          useMaterial3: true,
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: AppColors.DARK_PRIMARY_COLOR, // define in AppColors
          scaffoldBackgroundColor: AppColors.DARK_BG_COLOR,
          textTheme: TextTheme(
              titleMedium: TextStyle(
                  color: AppColors.WHITE_COLOR,
                  fontSize: 16,
                  fontWeight: FontWeight.w500)), // define in AppColors
          appBarTheme: AppBarTheme(
            backgroundColor: AppColors.DARK_PRIMARY_COLOR,
            foregroundColor: Colors.white,
            iconTheme: IconThemeData(color: Colors.white),
          ),
          colorScheme: ColorScheme.dark(
            primary: AppColors.DARK_PRIMARY_COLOR,
            secondary: AppColors.DARK_SECONDARY_COLOR, // define in AppColors
            background: AppColors.DARK_BG_COLOR,
            onPrimary: Colors.white,
            onSecondary: Colors.black54, // Adjust as needed
          ),
          useMaterial3: true,
        ),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaleFactor: 1.0, // Fixed font size
            ),
            child: child!,
          );
        },
        // theme: ThemeData(
        //   useMaterial3: true,
        //   colorSchemeSeed: AppColors.PRIMARY_COLOR,
        // ),
      ),
    );
  }
}

// - Keyboard hide by tapping
class AppAnnotatedRegionWidget extends StatelessWidget {
  const AppAnnotatedRegionWidget({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        // This is used to set the navigation bar color and icons
        // It will not change the status bar color
        value: SystemUiOverlayStyle(
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarDividerColor: Colors.transparent,
          systemNavigationBarIconBrightness:
              Theme.of(context).brightness == Brightness.dark
                  ? Brightness.light
                  : Brightness.dark,
          systemNavigationBarContrastEnforced: true,
        ),
        child: child,
      ),
    );
  }
}
