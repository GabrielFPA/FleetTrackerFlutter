import 'package:flutter/material.dart';
import 'tela_exibicao.dart'; // Importa a segunda tela

class TelaEnvio extends StatefulWidget {
  @override
  _TelaEnvioState createState() => _TelaEnvioState();
}

class _TelaEnvioState extends State<TelaEnvio> {
  // Controladores para capturar o texto dos inputs
  final TextEditingController _modeloController = TextEditingController();
  final TextEditingController _placaController = TextEditingController();

  void _irParaExibicao() {
    String modelo = _modeloController.text;
    String placa = _placaController.text;

    if (modelo.isNotEmpty && placa.isNotEmpty) {
      // Navega para a próxima tela passando os dados via construtor
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaExibicao(
            modelo: modelo,
            placa: placa,
          ),
        ),
      );
    } else {
      // Alerta simples caso os campos estejam vazios
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Por favor, preencha todos os campos!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cadastro de Veículo"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _modeloController,
              decoration: InputDecoration(
                labelText: "Modelo do Veículo",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.directions_car),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: _placaController,
              decoration: InputDecoration(
                labelText: "Placa do Veículo",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.confirmation_number),
              ),
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: _irParaExibicao,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text("REVISAR E ENVIAR", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}