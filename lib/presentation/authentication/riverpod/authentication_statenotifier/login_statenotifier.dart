import 'package:employe_management/presentation/authentication/riverpod/authentication_states/login_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class LoginRiverpod extends StateNotifier<LoginState?> {
  LoginRiverpod() : super(LoginState());

  void setUsername(String value) {
    state ??= LoginState();
    state = state!.copyWith(username: value);
  }

  void setPassword(String value) {
    state ??= LoginState();
    state = state!.copyWith(password: value);
  }

  void clear() {
    state = null;
  }
}
