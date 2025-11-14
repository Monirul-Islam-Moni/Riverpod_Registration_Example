import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void toggleSnackbar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).clearSnackBars();

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(seconds: 1),
      content: Text(message),
      showCloseIcon: true,
    ),
  );
}
