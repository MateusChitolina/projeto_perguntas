import 'package:flutter/material.dart';
import 'package:projeto_perguntas/exibir_respostas.dart';
import 'package:projeto_perguntas/questionario.dart';

void main() => runApp(PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp> {
  var perguntaSelecionada = 0;
  final List<Map<String, Object>> perguntas = [
    {
      'pergunta': 'Qual é a sua cor favorita?',
      'resposta': [
        {'texto': 'Resposta 1', 'nota': 10},
        {'texto': 'Resposta 2', 'nota': 20},
        {'texto': 'Resposta 3', 'nota': 30},
      ],
      'respostaDigitada': false,
    },
    {
      'pergunta': 'Qual é o seu animal favorito?',
      'resposta': [
        {'texto': 'Resposta 1', 'nota': 10},
        {'texto': 'Resposta 2', 'nota': 20},
        {'texto': 'Resposta 3', 'nota': 30},
      ],
      'respostaDigitada': false,
    },
    {
      'pergunta': 'Qual é o seu esporte favorito?',
      'resposta': [
        {'texto': 'Resposta 1', 'nota': 10},
        {'texto': 'Resposta 2', 'nota': 20},
        {'texto': 'Resposta 3', 'nota': 30},
      ],
      'respostaDigitada': false,
    },
    {'pergunta': 'Qual é o seu esporte favorito?', 'respostaDigitada': true},
  ];

  List<Map<String, Object>> respostas = [];

  late var responder = () {
    setState(() {
      perguntaSelecionada++;
    });
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Perguntas', style: TextStyle(color: Colors.white),), backgroundColor: Colors.blueGrey),
        body: Center(
          child: Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 127, 164, 182),
              borderRadius: BorderRadius.circular(12),
              border: BoxBorder.all(color: Colors.blueGrey),
            ),
            margin: EdgeInsetsGeometry.all(20),
            child: perguntaSelecionada > perguntas.length - 1
                ? ExibirRespostas(
                    respostas,
                    () => setState(() {
                      perguntaSelecionada = 0;
                      respostas = [];
                    }),
                  )
                : Questionario(
                    perguntas,
                    perguntaSelecionada,
                    responder,
                    respostas,
                  ),
          ),
        ),
      ),
    );
  }
}

class PerguntaApp extends StatefulWidget {
  const PerguntaApp({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PerguntaAppState();
  }
}
