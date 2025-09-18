part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthState {
  final AuthStatus status;
  final LoginResponse? response;
  final String? error;

  const AuthState({
    required this.status,
    this.response,
    this.error,
  });

  const AuthState.initial() : this(status: AuthStatus.initial);

  const AuthState.loading() : this(status: AuthStatus.loading);

  const AuthState.success(LoginResponse response)
      : this(status: AuthStatus.success, response: response);

  const AuthState.failure(String error)
      : this(status: AuthStatus.failure, error: error);
}
