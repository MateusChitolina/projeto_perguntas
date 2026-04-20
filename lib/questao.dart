import 'package:flutter/material.dart';

class Questao extends StatelessWidget {
  final String _questao;

  const Questao(this._questao, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsetsGeometry.all(20),
      alignment: AlignmentGeometry.center,
      child: Text(
        _questao,
        style: TextStyle(fontSize: 25, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
