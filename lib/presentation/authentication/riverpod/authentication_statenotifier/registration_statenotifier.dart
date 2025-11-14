import 'package:employe_management/presentation/authentication/riverpod/authentication_states/regiration_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class RegistrationRiverpod extends StateNotifier<RegirationState?> {
  RegistrationRiverpod() : super(RegirationState());

  void setRegistrationItems({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? passwod,
  }) {
    state ??= RegirationState();
    state = state!.copyWith(
      phone: phone,
      passwod: passwod,
      lastName: lastName,
      firstName: firstName,
      email: email,
    );
  }

  void clear() {
    state = null;
  }
}
