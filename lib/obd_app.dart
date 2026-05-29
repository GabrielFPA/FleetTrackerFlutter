import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';

class OBDApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OBDHome(),
    );
  }
}

class OBDHome extends StatefulWidget {
  @override
  _OBDHomeState createState() => _OBDHomeState();
}

class _OBDHomeState extends State<OBDHome> {
  BluetoothConnection? connection;
  bool conectado = false;
  String rpm = "0";

  @override
  void initState() {
    super.initState();
    ligarBluetooth();
  }

  
  Future<void> ligarBluetooth() async {
    await FlutterBluetoothSerial.instance.requestEnable();
  }

  
  Future<void> conectarOBD() async {
    try {
      List<BluetoothDevice> devices =
          await FlutterBluetoothSerial.instance.getBondedDevices();

      BluetoothDevice obd =
          devices.firstWhere((d) => d.name!.contains("OBD"));

      connection = await BluetoothConnection.toAddress(obd.address);

      setState(() => conectado = true);

      inicializarOBD();
      escutarDados();
    } catch (e) {
      print("Erro conexão: $e");
    }
  }

  
  void inicializarOBD() {
    enviar("ATZ"); 
    enviar("ATE0"); 
    enviar("ATL0"); 
    enviar("ATS0"); 
    enviar("ATSP0"); 
  }

  
  void enviar(String comando) {
    connection?.output.add(utf8.encode("$comando\r"));
  }

  
  void lerRPM() {
    enviar("010C");
  }

  
  void escutarDados() {
    connection?.input?.listen((data) {
      String resposta = ascii.decode(data);

      if (resposta.contains("41 0C")) {
        List<String> bytes = resposta.split(" ");

        if (bytes.length >= 4) {
          int A = int.parse(bytes[2], radix: 16);
          int B = int.parse(bytes[3], radix: 16);

          int valorRPM = ((A * 256) + B) ~/ 4;

          setState(() {
            rpm = valorRPM.toString();
          });
        }
      }
    });
  }

  @override
  void dispose() {
    connection?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Leitor OBD-II")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              conectado ? "Conectado ao OBD" : "Desconectado",
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 30),

            Text(
              "RPM do Motor",
              style: TextStyle(fontSize: 22),
            ),

            Text(
              rpm,
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: conectarOBD,
              child: Text("Conectar OBD-II"),
            ),

            ElevatedButton(
              onPressed: lerRPM,
              child: Text("Ler RPM"),
            ),
          ],
        ),
      ),
    );
  }
}