import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ForgotPasswordStep { enterEmail, verifyOtpAndReset }

class ForgotPasswordState {
  final ForgotPasswordStep step;
  final bool isLoading;
  final String? email;
  final String? errorMessage;

  const ForgotPasswordState({
    this.step = ForgotPasswordStep.enterEmail,
    this.isLoading = false,
    this.email,
    this.errorMessage,
  });

  ForgotPasswordState copyWith({
    ForgotPasswordStep? step,
    bool? isLoading,
    String? email,
    String? errorMessage,
  }) {
    return ForgotPasswordState(
      step: step ?? this.step,
      isLoading: isLoading ?? this.isLoading,
      email: email ?? this.email,
      errorMessage: errorMessage,
    );
  }
}

class ForgotPasswordNotifier extends StateNotifier<ForgotPasswordState> {
  ForgotPasswordNotifier() : super(const ForgotPasswordState());

  Future<bool> verifyEmail(String email) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      // Simulate API call to check if email exists
      await Future.delayed(const Duration(seconds: 2));
      state = state.copyWith(
        isLoading: false,
        step: ForgotPasswordStep.verifyOtpAndReset,
        email: email,
      );
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> resetPassword({
    required String otp,
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (newPassword != confirmPassword) {
      state = state.copyWith(errorMessage: 'Passwords do not match.');
      return false;
    }
    if (otp.length != 6) {
      state = state.copyWith(
        errorMessage: 'Please enter a valid 6-digit code.',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      // Simulate API call to reset password with OTP
      await Future.delayed(const Duration(seconds: 2));
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }
}

final forgotPasswordNotifierProvider =
    StateNotifierProvider.autoDispose<
      ForgotPasswordNotifier,
      ForgotPasswordState
    >((ref) {
      return ForgotPasswordNotifier();
    });
