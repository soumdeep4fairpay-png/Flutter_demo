import 'package:flutter/material.dart';

Widget customTextField({
  required TextEditingController controller,
  required String label,
  bool obscure = false,
  TextInputType keyboardType = TextInputType.text,
  Widget? suffix,
  required FormFieldValidator<String>? validator,
  required AutovalidateMode autoValidateMode,
  ValueChanged<String>? onChanged,
}) {

  return TextFormField(
    controller: controller,
    autovalidateMode: autoValidateMode,
    validator: validator,
    onChanged: onChanged,
    obscureText: obscure,
    keyboardType: keyboardType,
    style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E)),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 11, color: Color(0xFF9E9EAE)),
      suffixIcon: suffix,
      filled: true,
      fillColor: const Color(0xFFF7F7FB),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFEAEAF2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF6B5CE7), width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
    ),
  );
}