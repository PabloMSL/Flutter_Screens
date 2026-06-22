import 'package:flutter/material.dart';

class CursosScreen extends StatelessWidget {
  const CursosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> cursos = [
      'Curso 1: Introducción a Flutter',
      'Curso 2: Desarrollo de Aplicaciones Móviles',
      'Curso 3: Diseño de Interfaces de Usuario',
      'Curso 4: Programación en Dart',
      'Curso 5: Integración con APIs',
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cursos disponibles'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: cursos.length,
        itemBuilder: (context, index){
          return Card(
            child: ListTile(
              leading: Icon(Icons.book, size: 20, color: Colors.greenAccent),
              title: Text(cursos[index], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              subtitle: Text("Cursos disponibles"), 
            ),
          );
        },
      ),
    );
  }
}