import 'package:employe_management/presentation/authentication/riverpod/authentication_statenotifier/registration_statenotifier.dart';
import 'package:employe_management/presentation/authentication/riverpod/authentication_states/regiration_state.dart';
import 'package:flutter_riverpod/legacy.dart';

final registrationRiverpod =
    StateNotifierProvider<RegistrationRiverpod, RegirationState?>(
      (ref) => RegistrationRiverpod(),
    );
