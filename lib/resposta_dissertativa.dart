import 'package:flutter/material.dart';

class RespostaDissertativa extends StatelessWidget {
  final TextEditingController controller;

  const RespostaDissertativa({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: TextField(controller: controller),
    );
  }
}
