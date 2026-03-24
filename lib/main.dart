import 'package:atv01_jokenpoh/telaResultado.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pedra, Papel, Tesoura',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const MyHomePage(title: 'Pedra, Papel, Tesoura'),
      // home: const TelaResultado()
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  _trocarTela(int escolhaUsuario) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => TelaResultado(escolhaUsuario: escolhaUsuario)));
  }
  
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

          Image.asset("images/padrao.png", width: 130),

          const SizedBox(height: 10),

          const Text(
            "Escolha do APP",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 60),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                child: Image.asset("images/pedra.png", width: 100),
                onTap: () {
                  _trocarTela(0);
                },
              ),
              GestureDetector(
                child: Image.asset("images/papel.png", width: 100),
                onTap: () {
                  _trocarTela(1);
                },
              ),
              GestureDetector(
                child: Image.asset("images/tesoura.png", width: 100),
                onTap: () {
                  _trocarTela(2);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
