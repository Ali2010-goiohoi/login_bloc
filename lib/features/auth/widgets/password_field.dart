import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool obscure;
  final VoidCallback toggleObscure;

  const PasswordField({
    super.key,
    required this.controller,
    required this.obscure,
    required this.toggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: "Password",
        hintText: "Enter your password",
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          onPressed: toggleObscure,
          icon: SvgPicture.asset(
            obscure ? "lib/assets/Icons/eye-off.svg" : "lib/assets/Icons/Eye.svg",
            width: 20,
            height: 20,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
