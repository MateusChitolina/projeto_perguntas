import 'package:flutter/material.dart';
import 'package:projeto_perguntas/resposta.dart';

class ExibirRespostas extends StatelessWidget {
  final List<Map<String, Object>> _respostas;
  final Function()? _callback;

  const ExibirRespostas(this._respostas, this._callback, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.all(30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 20,
        children: [
          Text('Parabéns!', style: TextStyle(fontSize: 26, color: Colors.white)),
          ..._respostas.map(
            (respose) => Column(
              children: [
                Text(
                  respose.cast()['pergunta'],
                  style: TextStyle(decorationThickness: 20, color: Colors.white),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Resposta: ',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(respose.cast()['resposta'], style: TextStyle(color: Colors.white),),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Nota da resposta: ',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(respose.cast()['nota'].toString(), style: TextStyle(color: Colors.white),),
                  ],
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Nota Total: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                _respostas
                    .fold(
                      0,
                      (total, resposta) =>
                          total + resposta.cast()['nota'] as int,
                    )
                    .toString(),
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          Resposta(
            () => _callback?.call(),
            'Retornar para a primeira pergunta.',
          ),
        ],
      ),
    );
  }
}
