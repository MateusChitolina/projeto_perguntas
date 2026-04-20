import 'package:flutter/material.dart';
import 'package:projeto_perguntas/questao.dart';
import 'package:projeto_perguntas/resposta.dart';

import 'resposta_dissertativa.dart';

class Questionario extends StatelessWidget {
  final List<Map<String, Object>> _perguntas;
  final int _perguntaSelecionada;
  final Function()? _responderCallback;
  final List<Map<String, Object>> _respostas;
  final TextEditingController textEditingController = TextEditingController();

  Questionario(
    this._perguntas,
    this._perguntaSelecionada,
    this._responderCallback,
    this._respostas, {
    super.key,
  });

  void _responder(String pergunta, String resposta, int nota) {
    _respostas.add({'pergunta': pergunta, 'resposta': resposta, 'nota': nota});
    textEditingController.clear();
    _responderCallback?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Questao(_perguntas[_perguntaSelecionada].cast()['pergunta']),
        Container(
          padding: EdgeInsetsGeometry.all(30),
          child: Column(
            spacing: 20,
            children:
                _perguntas[_perguntaSelecionada].cast()['respostaDigitada']
                ? [
                    RespostaDissertativa(controller: textEditingController),
                    Resposta(
                      () => _responder(
                        _perguntas[_perguntaSelecionada].cast()['pergunta'],
                        textEditingController.text,
                        0,
                      ),
                      'Confirmar',
                    ),
                  ]
                : (_perguntas[_perguntaSelecionada].cast()['resposta']
                          as List<Map<String, Object>>)
                      .map(
                        (resposta) => Resposta(
                          () => _responder(
                            _perguntas[_perguntaSelecionada].cast()['pergunta'],
                            resposta['texto'] as String,
                            resposta['nota'] as int,
                          ),
                          resposta['texto'] as String,
                        ),
                      )
                      .toList(),
          ),
        ),
      ],
    );
  }
}
