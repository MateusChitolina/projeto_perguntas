import 'package:flutter/material.dart';

class Resposta extends StatelessWidget {
  final Function() _responder;
  final String _textoResposta;

  const Resposta(this._responder, this._textoResposta, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _responder,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
          foregroundColor: WidgetStateProperty.all(Colors.white),
        ),
        child: Text(_textoResposta),
      ),
    );
  }
}
