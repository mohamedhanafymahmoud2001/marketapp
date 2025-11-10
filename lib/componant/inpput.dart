import 'package:flutter/material.dart';
import 'package:market_app/prov/prov.dart';
import 'package:provider/provider.dart';

class InputApp extends StatelessWidget {
  const InputApp({
    super.key,
    required this.hint,
    required this.controller,
    required this.icon,
    required this.keyboard,
    this.validator,
  });

  final TextEditingController controller;
  final String hint;
  final Widget icon;
  final TextInputType keyboard;
  final String? Function(String?)? validator; // ✅ دالة الفاليديشن من الخارج

  @override
  Widget build(BuildContext context) {
    return Consumer<Control>(
      builder: (context, val, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboard,
            validator:
                validator ??
                (value) {
                  if (value == null || value.isEmpty) {
                    return "الحقل فارغ";
                  }
                  return null;
                },
            decoration: InputDecoration(
              prefixIcon: icon,
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        );
      },
    );
  }
}
