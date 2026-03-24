import 'package:fineweld_customer/screens/auth/sign_up.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:nb_utils/nb_utils.dart';
import '../components/text_buttons.dart';
import '../main.dart';
import '../utils/colors.dart';
import 'auth/sign_in.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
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
      builder: (context) {
        return Scaffold(
          body: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: SizedBox(
              height: context.height(), // 👈 full screen height
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center, // 👈 vertical center
                  children: [
                    45.height,
                    Center(
                      child: Text(
                        "Let's you in",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: appStore.isDarkMode
                              ? scaffoldLightColor
                              : scaffoldDarkColor,
                        ),
                      ),
                    ),
                    20.height,
                    AppButtonLarge(
                      text: 'Sign in With OTP',
                      onTap: () {
                        SignInScreen().launch(context);
                      },
                    ),
                    20.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                            color: appStore.isDarkMode
                                ? scaffoldLightColor
                                : scaffoldDarkColor,
                          ),
                        ),
                        5.width,
                        TextButton(
                          onPressed: () {
                            SignUpScreen().launch(context);
                          },
                          child: Text(
                            'Sign up',
                            style: TextStyle(
                              color: scribblrPrimaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
