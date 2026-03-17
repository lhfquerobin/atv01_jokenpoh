import 'package:flutter/material.dart';

class TelaResultado extends StatefulWidget {
  const TelaResultado({super.key});

  @override
  State<TelaResultado> createState() => _TelaResultadoState();
}

class _TelaResultadoState extends State<TelaResultado> {
  @override
  Widget build(BuildContext context) {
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

          Image.asset("images/papel.png"),

          const SizedBox(height: 10),

          const Text(
            "Escolha do APP",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 60),

          Image.asset("images/pedra.png"),

          const SizedBox(height: 10),

          const Text(
            "Sua Escolha",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 60),

          Image.asset(
            "images/icons8-perder-48.png",
            width: 140,
            height: 140,
            fit: BoxFit.cover,),

          const Text(
            "Você Perdeu/venceu",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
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
          )
        ],
      ),
    );
  }
}
