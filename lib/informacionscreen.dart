import 'package:flutter/material.dart';

class InformacionScreen extends StatelessWidget {
  const InformacionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Información'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.info, size: 90, color: Colors.orange,),
            Text("Esta aplicacion permite explicar la navegacion en flutter por medio de Navigator.push y Navigator.pop", style: TextStyle(fontSize: 20), textAlign: TextAlign.center,),
            SizedBox(height: 15,),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Regresar"),
            )
          ]
        ),
      )
    );
  }
}