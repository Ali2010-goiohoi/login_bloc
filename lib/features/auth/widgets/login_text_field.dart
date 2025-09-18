import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginTextField extends StatelessWidget {
  final TextEditingController controller;
  final bool? isValid;

  const LoginTextField({
    super.key,
    required this.controller,
    this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: "Email",
        hintText: "Enter your email address",
        border: const OutlineInputBorder(),
        suffixIcon: (isValid == null)
            ? null
            : Padding(
          padding: const EdgeInsets.all(12.0),
          child: SvgPicture.asset(
            isValid == true
                ? "lib/assets/Icons/correct.svg"
                : "lib/assets/Icons/WarningCircle.svg",
            width: 20,
            height: 20,
            color: isValid == true ? Colors.green : Colors.red,
          ),
        ),
      ),
    );
  }
}
