import 'package:flutter/material.dart';

class EntryWidget extends StatelessWidget {
  const EntryWidget({
    super.key,
    this.name,
    this.textEditingController,
    this.onChanged,
    this.hintText,
    this.value,
  });

  final String? name;
  final String? hintText;
  final TextEditingController? textEditingController;
  final Function(String value)? onChanged;
  final String? value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: textEditingController,
          onChanged: onChanged,
          initialValue: value,
          decoration: InputDecoration(
            labelText: name,
            hintText: hintText,
            hintStyle: TextStyle(fontSize: 12),
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
