import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';

import 'screens/splash_screen.dart';
import 'screens/walkthrough_screen.dart';
import 'store/app_store.dart';
import 'utils/app_theme.dart';
import 'utils/colors.dart';
import 'package:firebase_core/firebase_core.dart';

AppStore appStore = AppStore();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialize(); // ⭐ REQUIRED FIX (nb_utils SharedPreferences)
  await Firebase.initializeApp();
  runApp(Provider<AppStore>(create: (_) => appStore, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> checkFirstSeen() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool('seen') ?? false;

    if (!seen) {
      await prefs.setBool('seen', true);
    }
    return seen;
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: appStore.isDarkMode
            ? scaffoldDarkColor
            : scaffoldPrimaryLight,
        statusBarIconBrightness: appStore.isDarkMode
            ? Brightness.light
            : Brightness.dark,
      ),
    );

    return Observer(
      builder: (_) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Scribblr',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: appStore.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        home: FutureBuilder<bool>(
          future: checkFirstSeen(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            return snapshot.data == true ? SplashScreen() : WalkthroughScreen();
          },
        ),
      ),
    );
  }
}
