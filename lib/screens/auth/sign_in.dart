import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../components/text_styles.dart';
import '../../controller/auth_controller.dart';
import '../../main.dart';
import '../../utils/colors.dart';
import '../../utils/common.dart';
import '../dashboard/dashboard.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController mobileController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  bool isOtpSent = false;
  bool isSendingOtp = false;

  @override
  void dispose() {
    mobileController.dispose();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        return Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                60.height,

                /// Title
                Text(
                  'Hello There 👋',
                  style: primarytextStyle(
                    size: 24,
                    color: appStore.isDarkMode
                        ? scaffoldLightColor
                        : scaffoldDarkColor,
                  ),
                ),

                15.height,

                Text(
                  'Enter your registered mobile number to receive OTP',
                  style: secondarytextStyle(size: 14),
                ),

                30.height,

                /// FORM
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      /// MOBILE FIELD
                      TextFormField(
                        controller: mobileController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        decoration: inputDecoration(
                          context,
                          labelText: "Mobile Number",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Mobile number is required";
                          }
                          if (value.length != 10) {
                            return "Enter valid 10-digit mobile number";
                          }
                          return null;
                        },
                      ),

                      /// OTP FIELD
                      /// OTP FIELD
                      if (isOtpSent) ...[
                        25.height,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(6, (index) {
                            return SizedBox(
                              width: 45,
                              child: TextFormField(
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                maxLength: 1,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                decoration: InputDecoration(
                                  counterText: "",
                                  filled: true,
                                  fillColor: appStore.isDarkMode
                                      ? Colors.grey.shade800
                                      : Colors.grey.shade200,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onChanged: (value) {
                                  if (value.isNotEmpty) {
                                    if (otpController.text.length < 6) {
                                      otpController.text += value;
                                    }
                                    FocusScope.of(context).nextFocus();
                                  }
                                },
                              ),
                            );
                          }),
                        ),
                      ],
                    ],
                  ),
                ),

                40.height,

                /// MAIN BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: scribblrPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: isSendingOtp
                        ? null
                        : () async {
                            if (!_formKey.currentState!.validate()) return;

                            setState(() {
                              isSendingOtp = true;
                            });

                            if (!isOtpSent) {
                              /// SEND OTP
                              bool sent = await AuthController.sendOtp(
                                mobileController.text.trim(),
                              );

                              if (sent) {
                                setState(() {
                                  isOtpSent = true;
                                });
                                toast("OTP Sent Successfully");
                              } else {
                                toast("Failed to send OTP");
                              }
                            } else {
                              /// VERIFY OTP
                              if (otpController.text.length != 6) {
                                toast("Enter 6 digit OTP");
                                setState(() {
                                  isSendingOtp = false;
                                });
                                return;
                              }

                              bool success = await AuthController.verifyOtp(
                                mobileController.text,
                                otpController.text,
                              );

                              if (success) {
                                toast("Login Successful");
                                DashboardScreen().launch(
                                  context,
                                  isNewTask: true,
                                );
                              } else {
                                toast("Invalid OTP");
                              }
                            }

                            setState(() {
                              isSendingOtp = false;
                            });
                          },
                    child: Text(
                      isSendingOtp
                          ? "Please wait..."
                          : isOtpSent
                          ? "Verify OTP"
                          : "Get OTP",
                      style: boldTextStyle(color: Colors.white),
                    ),
                  ),
                ),

                20.height,
              ],
            ),
          ),
        );
      },
    );
  }
}
