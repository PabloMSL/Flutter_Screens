import 'package:flutter/material.dart';
import 'perfilscreen.dart';
import 'informacionscreen.dart';
import 'cursosscreen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const InicioScreen(),
    );
  }
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  void abrirPantalla(BuildContext context, Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pantalla),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Principal'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Icon(Icons.apps, size: 90, color: Colors.indigo),
            const SizedBox(height: 15,),
            const Text('Aplicacion de Navegacion', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),),
            const SizedBox(height: 10,),
            const Text('Seleccione una opcion para abrir una nueva pantalla', style: TextStyle(fontSize: 16), textAlign: TextAlign.center),
            const SizedBox(height: 30,),
            Card(
              elevation: 4,
              child: ListTile(

                leading: Icon(Icons.person, size: 30, color: Colors.amberAccent),
                title: Text("Perfil", style: TextStyle(fontSize:22),),
                subtitle: Text("Ver información de usuario"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(context, PerfilScreen());
                },
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.info, size: 30, color: Colors.lightGreenAccent),
                title: Text("Información", style: TextStyle(fontSize:22),),
                subtitle: Text("Ver Informacion del usuario"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(context, InformacionScreen());
                },
              ),
            ),
            Card(
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.book, size: 30, color: Colors.lightGreenAccent),
                title: Text("Cursos", style: TextStyle(fontSize:22),),
                subtitle: Text("Ver cursos disponibles"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  abrirPantalla(context, CursosScreen());
                },
              ),
            )
          ],
        ),
      )
    );
  }
}