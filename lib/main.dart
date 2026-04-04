import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/providers/app_config_provider.dart';
import 'package:evently_app/core/theme/app_theme.dart';
import 'package:evently_app/firebase_options.dart';
import 'package:evently_app/screens/App%20setup/app_setup.dart';
import 'package:evently_app/screens/App%20setup/login/login_screen.dart';
import 'package:evently_app/screens/Home%20Screen/home_screen.dart';
import 'package:evently_app/screens/Splash%20screen/splash_screen.dart';
import 'package:evently_app/screens/sign%20up/sign_up.dart';
import 'package:evently_app/utils/shared_preferences_constants.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late AppConfigProvider appConfigProvider;
  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) {
        return AppConfigProvider();
      },
      child: Consumer<AppConfigProvider>(
        builder: (context, Provider, _) {
          this.appConfigProvider = Provider;
          return MaterialApp(
            locale: Locale(Provider.locale),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            themeMode: Provider.themeMode,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            routes: {
              SplashScreen.routeName: (context) => const SplashScreen(),
              AppSetup.routeName: (context) => const AppSetup(),
              LoginScreen.routeName:(context)=>const LoginScreen(),
              SignUpScreen.routeName:((context)=> const SignUpScreen()),
              HomeScreen.routeName:((context)=> const HomeScreen())
            },
            initialRoute: SplashScreen.routeName,
          );
        },
      ),
    );
  }

  Future<void> init() async {
    final pref = await SharedPreferences.getInstance();
    var locale = pref.getString(SharedPreferencesKeys.locale.value) ?? 'en';
    var isDark = pref.getBool(SharedPreferencesKeys.isDark.value) ?? false;
    appConfigProvider.themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    appConfigProvider.changeLocale(locale);
  }
}
