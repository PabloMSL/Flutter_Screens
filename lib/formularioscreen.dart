import 'package:flutter/material.dart';


class InscripcionScreen extends StatefulWidget {
  const InscripcionScreen({super.key});

  @override
  State<InscripcionScreen> createState() => _InscripcionScreenState();
}

class _InscripcionScreenState extends State<InscripcionScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController documentoController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController actividadController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
     