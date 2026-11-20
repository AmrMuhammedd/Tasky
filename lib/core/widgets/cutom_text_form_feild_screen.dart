import 'package:flutter/material.dart';

class CutomTextFormFeildScreen extends StatelessWidget {
  CutomTextFormFeildScreen({
    super.key,
    required this.taskDescriptionController,
    this.maxLines,
    required this.hintText,
    this.validator,
   required this.title
  });
final String title;
  final TextEditingController taskDescriptionController;
  final int? maxLines;
  final String hintText;
  final  Function(String?) ? validator;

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
          // validator: (value) {
          // if (value == null || value.trim().isEmpty)
          // return "Write the task Description";
          // return null;
          // },
          validator:validator!=null ? (String? value) => validator!(value) : null,
          maxLines: maxLines,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hintText,

            // hint: Text("e.g. Sarah Khalid"),
            filled: true,
            fillColor: Color(0xff282828),
            hintStyle: TextStyle(color: Color(0xFF6D6D6D)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
          cursorColor: Colors.white,
        ),
      ],
    );
  }
}
