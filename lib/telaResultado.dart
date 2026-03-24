import 'dart:math';

import 'package:flutter/material.dart';

class TelaResultado extends StatefulWidget {
  final int escolhaUsuario;

  const TelaResultado({super.key, required this.escolhaUsuario});

  @override
  State<TelaResultado> createState() =>
      _TelaResultadoState(escolhaUsuario: escolhaUsuario);
}

class _TelaResultadoState extends State<TelaResultado> {
  final int escolhaUsuario;

  _TelaResultadoState({required this.escolhaUsuario});

  var random = Random();
  late int escolhaBot;
  var resultado = 1;

  void geraEscolhaBot() {
    escolhaBot = random.nextInt(3);
  }

  void gerarResultado() {
    if (escolhaUsuario == escolhaBot) resultado = 2;
    if ((escolhaUsuario == 1 && escolhaBot == 0) ||
        (escolhaUsuario == 2 && escolhaBot == 1) ||
        (escolhaUsuario == 0 && escolhaBot == 2)) {
      resultado = 0;
      return;
    }
  }

  Map vitoria = {
    0: 'images/icons8-vitoria-48.png',
    1: 'images/icons8-perder-48.png',
    2: 'images/icons8-aperto-de-maos-100.png'
  };

  Map opcoesEscolha = {
    0: 'images/pedra.png',
    1: 'images/papel.png',
    2: 'images/tesoura.png',
  };

  @override
  Widget build(BuildContext context) {
    geraEscolhaBot();
    gerarResultado();
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.red,
            child: const Center(
              child: Text(
                "Pedra, Papel, Tesoura",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 50),

          Image.asset(opcoesEscolha[escolhaBot]),

          const SizedBox(height: 10),

          const Text(
            "Escolha do APP",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 60),

          Image.asset(opcoesEscolha[escolhaUsuario]),

          const SizedBox(height: 10),

          const Text(
            "Sua Escolha",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 60),

          Image.asset(
            vitoria[resultado],
            width: 140,
            height: 140,
            fit: BoxFit.cover,
          ),

          const Text(
            "Você Perdeu/Venceu",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Jogar novamente',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
