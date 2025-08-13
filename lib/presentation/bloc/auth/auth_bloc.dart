import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/validators.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    // Validate email
    if (event.email.isEmpty) {
      emit(const AuthFailure(error: AppConstants.emailRequired));
      return;
    }

    if (!Validators.isValidEmail(event.email)) {
      emit(const AuthFailure(error: AppConstants.emailInvalid));
      return;
    }

    // Validate password
    if (event.password.isEmpty) {
      emit(const AuthFailure(error: AppConstants.passwordRequired));
      return;
    }

    if (!Validators.isValidPassword(event.password)) {
      emit(const AuthFailure(error: AppConstants.passwordInvalid));
      return;
    }

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // For demo purposes, any valid email and password will work
    emit(const AuthSuccess(message: AppConstants.loginSuccess));
  }

  void _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) {
    emit(AuthInitial());
  }
}
