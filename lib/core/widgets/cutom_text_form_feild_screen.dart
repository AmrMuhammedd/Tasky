import 'package:flutter/material.dart';

class CutomTextFormFeildScreen extends StatelessWidget {
  CutomTextFormFeildScreen({
    super.key,
    required this.taskDescriptionController,
    this.maxLines,
    required this.hintText,
    this.validator,
    required this.title,
  });

  final String title;
  final TextEditingController taskDescriptionController;
  final int? maxLines;
  final String hintText;
  final Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xFFFFFCFC),
          ),
        ),
        SizedBox(height: 8),

        TextFormField(
          controller: taskDescriptionController,
          validator: validator != null
              ? (String? value) => validator!(value)
              : null,
          maxLines: maxLines,
          style: Theme.of(context).textTheme.labelMedium,
          decoration: InputDecoration(
            hintText: hintText,

            // hint: Text("e.g. Sarah Khalid"),
          ),
        //  cursorColor: Colors.white,
        ),
      ],
    );
  }
}
