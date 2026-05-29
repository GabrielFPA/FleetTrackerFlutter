import 'package:fleettracker_app/home_page.dart';
import 'package:flutter/material.dart';
import 'tela_envio.dart';

class TelaExibicao extends StatelessWidget {
  final String modelo;
  final String placa;

  // Construtor que recebe os dados
  TelaExibicao({required this.modelo, required this.placa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Confirmar Dados"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.assignment_turned_in, size: 80, color: Colors.green),
              SizedBox(height: 20),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text("Modelo"),
                        subtitle: Text(modelo, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                      Divider(),
                      ListTile(
                        title: Text("Placa"),
                        subtitle: Text(placa, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // Aqui você integraria com sua API/Firebase
                  print("Enviando $modelo - $placa para o servidor...");
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Dados enviados com sucesso para o sistema!")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("CONFIRMAR ENVIO FINAL", style: TextStyle(color: Colors.white)),
              ),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage())),
                child: Text("Corrigir dados"),
              )
            ],
          ),
        ),
      ),
    );
  }
}