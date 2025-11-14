import 'dart:developer';
import 'package:employe_management/common/widgets/toggle_snackbar.dart';
import 'package:employe_management/presentation/authentication/riverpod/authenticaton_riverpod/registartion_riverpod.dart';
import 'package:employe_management/presentation/authentication/widgets/entry_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegistrationPage extends ConsumerStatefulWidget {
  const RegistrationPage({super.key});

  @override
  ConsumerState<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends ConsumerState<RegistrationPage> {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registration Page")),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(registrationRiverpod.notifier).clear();
          toggleSnackbar(context, "refresh done");
        },
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                //---> first name
                Consumer(
                  builder: (context, ref, _) {
                    final firstName = ref.watch(
                      registrationRiverpod.select((value) => value?.firstName),
                    );

                    return EntryWidget(
                      onChanged: (value) {
                        ref
                            .read(registrationRiverpod.notifier)
                            .setRegistrationItems(firstName: value);
                      },
                      hintText: "Enter your name",
                      name: "First Name",
                      value: firstName,
                    );
                  },
                ),
                SizedBox(height: 10),

                //---> last name
                Consumer(
                  builder: (context, ref, _) {
                    final lastName = ref.watch(
                      registrationRiverpod.select((value) => value?.lastName),
                    );

                    return EntryWidget(
                      onChanged: (value) {
                        ref
                            .read(registrationRiverpod.notifier)
                            .setRegistrationItems(lastName: value);
                      },
                      hintText: "Enter your name",
                      name: "Last Name",
                      value: lastName,
                    );
                  },
                ),
                SizedBox(height: 10),

                //---> email
                Consumer(
                  builder: (context, ref, _) {
                    final email = ref.watch(
                      registrationRiverpod.select((value) => value?.email),
                    );

                    return EntryWidget(
                      onChanged: (value) {
                        ref
                            .read(registrationRiverpod.notifier)
                            .setRegistrationItems(email: value);
                      },
                      hintText: "Enter your email",
                      name: "Email",
                      value: email,
                    );
                  },
                ),
                SizedBox(height: 10),

                Consumer(
                  builder: (context, ref, _) {
                    final phone = ref.watch(
                      registrationRiverpod.select((value) => value?.phone),
                    );

                    return EntryWidget(
                      onChanged: (value) {
                        ref
                            .read(registrationRiverpod.notifier)
                            .setRegistrationItems(phone: value);
                      },
                      hintText: "Enter your phone",
                      name: "Phone",
                      value: phone,
                    );
                  },
                ),
                SizedBox(height: 10),

                //---> password
                EntryWidget(
                  hintText: "Enter your password",
                  name: "Password",
                  textEditingController: passwordController,
                ),
                SizedBox(height: 10),

                //---> confirm password
                EntryWidget(
                  hintText: "Enter your confirm password",
                  name: "Confirm Password",
                  textEditingController: confirmPasswordController,
                ),
                SizedBox(height: 10),

                //---> submit button
                Consumer(
                  builder: (context, ref, _) {
                    return InkWell(
                      onTap: () {
                        final passwordMatched =
                            passwordController.text ==
                            confirmPasswordController.text;
                        if (passwordMatched) {
                          ref
                              .read(registrationRiverpod.notifier)
                              .setRegistrationItems(
                                passwod: confirmPasswordController.text,
                              );
                        } else {
                          toggleSnackbar(context, "wrong password");
                        }

                        log(
                          "user credentials --> ${ref.read(registrationRiverpod.select((value) => value.toString()))}",
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.purple,
                        ),
                        child: Text(
                          "Submit",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
