import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  // Step 1: email input
  final emailC = TextEditingController();

  // Step 2: OTP inputs (4 digit example)
  final otpControllers = List.generate(4, (_) => TextEditingController());
  final otpFocusNodes = List.generate(4, (_) => FocusNode());

  // Step 3: reset password inputs
  final newPasswordC = TextEditingController();
  final confirmPasswordC = TextEditingController();

  // state
  var isLoading = false.obs;
  var otpTimer = 30.obs; // seconds remaining
  Timer? _timer;
  var isOtpSent = false.obs;
  var canResend = false.obs;

  // simple validation results
  var emailError = RxnString();
  var otpError = RxnString();
  var resetError = RxnString();

  // called when user confirms their email to send OTP
  Future<void> sendResetEmail() async {
    final email = emailC.text.trim();
    emailError.value = null;
    if (!_isValidEmail(email)) {
      emailError.value = "Enter a valid email";
      return;
    }

    isLoading.value = true;
    try {
      // TODO: call your API to create/reset OTP and send to email
      await Future.delayed(const Duration(seconds: 1)); // simulate network

      isOtpSent.value = true;
      _startOtpTimer();
      Get.snackbar("OTP sent", "A verification code was sent to $email",
          snackPosition: SnackPosition.BOTTOM);
      // navigate to OTP screen
      Get.toNamed('/otp');
    } catch (e) {
      Get.snackbar("Error", "Failed to send OTP. Try again.");
    } finally {
      isLoading.value = false;
    }
  }

  // Verify OTP entered by user
  Future<void> verifyOtp() async {
    otpError.value = null;
    final otp = otpControllers.map((c) => c.text.trim()).join();
    if (otp.length < 4) {
      otpError.value = "Enter the 4-digit code";
      return;
    }

    isLoading.value = true;
    try {
      // TODO: verify OTP with your backend
      await Future.delayed(const Duration(seconds: 1));

      // if success:
      Get.offNamed('/reset-password'); // replace OTP route with reset screen
    } catch (e) {
      otpError.value = "Invalid code";
    } finally {
      isLoading.value = false;
    }
  }

  // Reset password after OTP verified
  Future<void> resetPassword() async {
    resetError.value = null;
    final p1 = newPasswordC.text;
    final p2 = confirmPasswordC.text;

    if (p1.length < 6) {
      resetError.value = "Password must be at least 6 characters";
      return;
    }
    if (p1 != p2) {
      resetError.value = "Passwords do not match";
      return;
    }

    isLoading.value = true;
    try {
      // TODO: call API to set new password
      await Future.delayed(const Duration(seconds: 1));

      Get.snackbar("Password reset", "Your password has been updated",
          snackPosition: SnackPosition.BOTTOM);
      // go to sign-in screen (replace navigation as required)
      Get.offAllNamed('/signin');
    } catch (e) {
      resetError.value = "Failed to reset password";
    } finally {
      isLoading.value = false;
    }
  }

  // OTP timer logic
  void _startOtpTimer() {
    _timer?.cancel();
    otpTimer.value = 30;
    canResend.value = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (otpTimer.value > 0) {
        otpTimer.value--;
      } else {
        canResend.value = true;
        _timer?.cancel();
      }
    });
  }

  Future<void> resendOtp() async {
    if (!canResend.value) return;
    // TODO call resend endpoint
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      Get.snackbar("OTP resent", "A new verification code was sent");
      _startOtpTimer();
    } finally {
      isLoading.value = false;
    }
  }

  bool _isValidEmail(String e) {
    final emailReg = RegExp(r"^[\w\-.]+@([\w\-]+\.)+[\w-]{2,4}$");
    return emailReg.hasMatch(e);
  }

  // focus moving helpers for OTP boxes
  void onOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < otpFocusNodes.length - 1) {
      otpFocusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      otpFocusNodes[index - 1].requestFocus();
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    emailC.dispose();
    for (final c in otpControllers) c.dispose();
    for (final f in otpFocusNodes) f.dispose();
    newPasswordC.dispose();
    confirmPasswordC.dispose();
    super.onClose();
  }
}
