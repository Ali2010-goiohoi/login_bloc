import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/login_title.dart';
import '../widgets/login_text_field.dart';
import '../widgets/password_field.dart';
import '../widgets/login_button.dart';
import '../widgets/social_buttons.dart';
import '../widgets/bottom_join.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = true;
  bool? isLoginValid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.failure) {
              setState(() => isLoginValid = false);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("❌ Error: ${state.error}")),
              );
            }
            if (state.status == AuthStatus.success) {
              setState(() => isLoginValid = true);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("✅ Login successful")),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),
                  const LoginTitle(),
                  const SizedBox(height: 40),
                  LoginTextField(controller: loginController, isValid: isLoginValid),
                  const SizedBox(height: 16),
                  PasswordField(
                    controller: passwordController,
                    obscure: obscurePassword,
                    toggleObscure: () {
                      setState(() => obscurePassword = !obscurePassword);
                    },
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text("Reset your password"),
                    ),
                  ),
                  const SizedBox(height: 20),
                  LoginButton(
                    login: loginController.text,
                    password: passwordController.text,
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text("Or"),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const SocialButtons(),
                  const SizedBox(height: 40),
                  const BottomJoin(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
