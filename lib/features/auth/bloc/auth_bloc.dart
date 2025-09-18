import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../login_response.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  AuthBloc(this.repository) : super(const AuthState.initial()) {
    on<AuthLoginEvent>(_onLogin);
  }

  Future<void> _onLogin(AuthLoginEvent event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    try {
      final response = await repository.login(
        login: event.login,
        password: event.password,
      );

      await _storage.write(key: "accessToken", value: response.accessToken);

      emit(AuthState.success(response));
    } catch (e) {
      emit(AuthState.failure(e.toString()));
    }
  }

  Future<String?> getAccessToken() async {
    return await _storage.read(key: "accessToken");
  }

  Future<void> logout() async {
    await _storage.delete(key: "accessToken");
    emit(const AuthState.initial());
  }
}
