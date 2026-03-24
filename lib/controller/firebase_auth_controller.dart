import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthController {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static String? _verificationId;
  static int? _resendToken;

  /// SEND OTP
  static Future<bool> sendOtp(String mobile) async {
    final completer = Completer<bool>();

    try {
      await _auth.signOut(); // 🔥 Clear previous session

      await _auth.verifyPhoneNumber(
        phoneNumber: mobile.startsWith("+") ? mobile : "+91$mobile",

        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
          print("Auto verification success");
        },

        verificationFailed: (FirebaseAuthException e) {
          print("Verification Failed: ${e.message}");
          completer.complete(false);
        },

        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
          _resendToken = resendToken;
          completer.complete(true);
        },

        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
        },
      );

      return completer.future;

    } catch (e) {
      print("Send OTP Error: $e");
      return false;
    }
  }

  /// VERIFY OTP
  static Future<bool> verifyOtp(String otp) async {
    try {
      if (_verificationId == null) return false;

      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: otp,
      );

      await _auth.signInWithCredential(credential);

      _verificationId = null;

      return true;

    } catch (e) {
      print("Verify OTP Error: $e");
      return false;
    }
  }
}