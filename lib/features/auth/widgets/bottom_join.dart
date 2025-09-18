import 'package:flutter/material.dart';

class BottomJoin extends StatelessWidget {
  const BottomJoin({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Don’t have an account?"),
        TextButton(
          onPressed: () {},
          child: const Text("Join"),
        ),
      ],
    );
  }
}
