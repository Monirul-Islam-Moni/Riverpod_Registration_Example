class RegirationState {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;
  final String? passwod;

  const RegirationState({
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.passwod,
  });

  RegirationState copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? passwod,
  }) => RegirationState(
    email: email ?? this.email,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    passwod: passwod ?? this.passwod,
    phone: phone ?? this.phone,
  );

  @override
  String toString() =>
      "Name: ${"${firstName ?? ""} ${lastName ?? ""}"}, Email: $email, Phone: +88$phone, Password: $passwod";
}
