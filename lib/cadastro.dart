import 'package:flutter/material.dart';
import 'confirmacao.dart';

class Cadastro extends StatefulWidget {
  const Cadastro({super.key});

  @override
  State<Cadastro> createState() => _CadastroState();
}

class _CadastroState extends State<Cadastro> {
  final nomeController = TextEditingController();
  final idadeController = TextEditingController();
  final emailController = TextEditingController();

  String? sexo;
  bool isTermosAceitos = false;

  final FocusNode idadeFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();

  void validarEEnviar() {
    String nome = nomeController.text.trim();
    String idadeTexto = idadeController.text.trim();
    String email = emailController.text.trim();

    if (nome.isEmpty) {
      mostrarErro("Nome é obrigatório");
      return;
    }

    if (idadeTexto.isEmpty) {
      mostrarErro("Idade é obrigatória");
      return;
    }

    int? idade;
    try {
      idade = int.parse(idadeTexto);
    } catch (e) {
      mostrarErro("Idade deve ser um número");
      return;
    }

    if (idade < 18) {
      mostrarErro("Você deve ter pelo menos 18 anos");
      return;
    }

    if (email.isEmpty || !email.contains("@") || !email.contains(".")) {
      mostrarErro("Email inválido");
      return;
    }

    if (sexo == null) {
      mostrarErro("Selecione o sexo");
      return;
    }

    if (!isTermosAceitos) {
      mostrarErro("Aceite os termos de uso");
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Confirmacao(
          nome: nome,
          idade: idadeTexto,
          email: email,
          sexo: sexo!,
          isTermosAceitos: isTermosAceitos,
        ),
      ),
    );
  }

  void mostrarErro(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Cadastro de Usuário"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  "Preencha os campos abaixo",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: nomeController,
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(idadeFocus),
                  decoration: InputDecoration(
                    hintText: "Nome",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: idadeController,
                  focusNode: idadeFocus,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  onSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(emailFocus),
                  decoration: InputDecoration(
                    hintText: "Idade",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: emailController,
                  focusNode: emailFocus,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    hintText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                DropdownButtonFormField<String>(
                  initialValue: sexo,
                  hint: const Text("Selecione o sexo"),
                  items: ["Masculino", "Feminino", "Outro"]
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      sexo = value;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Checkbox(
                      value: isTermosAceitos,
                      onChanged: (value) {
                        setState(() {
                          isTermosAceitos = value!;
                        });
                      },
                    ),
                    const Expanded(child: Text("Aceito os termos de uso")),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: validarEEnviar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.all(15),
                    ),
                    child: const Text(
                      "Cadastrar",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
