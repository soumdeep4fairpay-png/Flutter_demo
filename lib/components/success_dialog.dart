import 'package:flutter/material.dart';
import '../models/user_models.dart';

class SuccessDialog extends StatelessWidget {
  final UserModel user;
  final VoidCallback onConfirm;

  const SuccessDialog({
    super.key,
    required this.user,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Row(
        children: [
          Icon(Icons.check_circle, color: Colors.green),
          SizedBox(width: 10),
          Text("Sign Up Successful"),
        ],
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: [
            const Text("Welcome to Jobsly! Here are your details:"),
            const SizedBox(height: 20),
            _buildDetailRow("Name", user.name),
            _buildDetailRow("Email", user.email),
            _buildDetailRow("Age", user.age),
            _buildDetailRow("Phone", user.phone),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: onConfirm,
          child: const Text(
            "Go to Login",
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4B3FE4)),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}

void showSuccessDialog(BuildContext context, UserModel user, VoidCallback onConfirm) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return SuccessDialog(user: user, onConfirm: onConfirm);
    },
  );
}
