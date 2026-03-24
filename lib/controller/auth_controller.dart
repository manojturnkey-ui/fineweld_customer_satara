import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../core/api.dart';
import '../core/app_logger.dart';
import 'firebase_auth_controller.dart';

class AuthController {

  static const String bypassNumber = "9897969500";

  /* =====================================================
      SEND OTP (FIREBASE ONLY)
  ====================================================== */
  static Future<bool> sendOtp(String mobile) async {
    try {
      String formattedMobile = mobile.startsWith("+91")
          ? mobile
          : "+91$mobile";

      AppLogger.info("Sending OTP to $formattedMobile");

      return await FirebaseAuthController.sendOtp(formattedMobile);

    } catch (e) {
      AppLogger.error("Send OTP Error: $e");
      return false;
    }
  }

  /* =====================================================
      VERIFY OTP
  ====================================================== */
  static Future<bool> verifyOtp(String mobile, String otp) async {
    AppLogger.info("========== VERIFY OTP START ==========");
    AppLogger.info("Mobile: $mobile");

    try {

      // 🔥 BYPASS CONDITION
      if (mobile == bypassNumber) {
        AppLogger.warning("Bypassing Firebase OTP for test number");
        return await _loginAfterOtp(mobile);
      }

      // 🔥 FIREBASE VERIFY
      bool firebaseSuccess = await FirebaseAuthController.verifyOtp(otp);

      if (!firebaseSuccess) {
        AppLogger.warning("Firebase OTP verification failed");
        return false;
      }

      // 🔥 BACKEND LOGIN
      return await _loginAfterOtp(mobile);

    } catch (e, stack) {
      AppLogger.error("Verify OTP Exception: $e");
      AppLogger.error(stack.toString());
      return false;
    } finally {
      AppLogger.info("========== VERIFY OTP END ==========\n");
    }
  }

  /* =====================================================
      LOGIN AFTER OTP
  ====================================================== */
  static Future<bool> _loginAfterOtp(String mobile) async {

    String formattedMobile = mobile.startsWith("+91")
        ? mobile
        : "+91$mobile";

    AppLogger.info("Calling Backend Login");
    AppLogger.info("Mobile: $formattedMobile");

    final response = await http.post(
      Uri.parse(ApiConfig.verifyOtp),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/x-www-form-urlencoded",
      },
      body: {"mobile": formattedMobile},
    ).timeout(const Duration(seconds: 15));

    AppLogger.info("Status: ${response.statusCode}");
    AppLogger.info("Body: ${response.body}");

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return await _handleLoginResponse(response);
    }

    return false;
  }

  /* =====================================================
      HANDLE LOGIN RESPONSE
  ====================================================== */
  static Future<bool> _handleLoginResponse(http.Response response) async {
    try {
      final decoded = json.decode(response.body);

      if (decoded == null || decoded['data'] == null) {
        AppLogger.error("Invalid response format");
        return false;
      }

      final data = decoded['data'];

      final int partyId = int.parse(data['party_id'].toString());
      final String companyName = data['company_name'];

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('party_id', partyId);
      await prefs.setString('company_name', companyName);

      // 🔥 FCM TOKEN
      String? token = await FirebaseMessaging.instance.getToken();

      if (token != null) {
        await http.post(
          Uri.parse(ApiConfig.saveCustomerToken),
          body: {
            "customer_id": partyId.toString(),
            "fcm_token": token
          },
        );
      }

      AppLogger.info("Login Success");
      return true;

    } catch (e, stack) {
      AppLogger.error("Handle Login Error: $e");
      AppLogger.error(stack.toString());
      return false;
    }
  }
}