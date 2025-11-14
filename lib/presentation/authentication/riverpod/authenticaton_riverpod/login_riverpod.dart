import 'package:employe_management/presentation/authentication/riverpod/authentication_statenotifier/login_statenotifier.dart';
import 'package:employe_management/presentation/authentication/riverpod/authentication_states/login_state.dart';
import 'package:flutter_riverpod/legacy.dart';

final loginRiverpod = StateNotifierProvider<LoginRiverpod, LoginState?>(
  (ref) => LoginRiverpod(),
);
