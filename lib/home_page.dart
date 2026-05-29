import 'package:fleettracker_app/obd_app.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 170,
              child: AspectRatio(
                aspectRatio: 1.0,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero 
                      ),
                      backgroundColor: Colors.greenAccent,
                      // foregroundColor: Colors.red
                    ),
                    onPressed: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => OBDApp()));
                    }, 
                    child: Text("Marcar Trajeto"))),
            ),
            SizedBox(height: 10, width: 10,),
            SizedBox(
              width: 170,
              child: AspectRatio(
                aspectRatio: 1.0,
                child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero 
                      ),
                      backgroundColor: Colors.blue,
                      alignment: Alignment.center,
                    ),
                    onPressed: () {}, 
                    icon: Icon(Icons.directions_car),
                    label: Text("Cadastrar Veículo"),
              )),
            )
          ],
        ),
      ),
    );
  }
}