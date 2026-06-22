import 'package:flutter/material.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person, size: 90, color: Colors.indigo),
                SizedBox(height: 15,),
                Text("Laura Perez", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),),
                Text("Aprendiz ADSO", style: TextStyle(fontSize: 18),),
                SizedBox(height: 15,),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Regresar"),
                )
                ],
            ),
          ),
        ),
      ),
    );
  }
}