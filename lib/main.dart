import 'package:flutter/material.dart';

import 'models/character_data.dart';
import 'screens/screen1_identity.dart';
import 'theme/app_theme.dart';

/// Flutter empieza a ejecutar la aplicación desde esta función.
void main() {
  runApp(const RpgCreatorApp());
}

/// Configura la app y crea un personaje vacío para el recorrido.
class RpgCreatorApp extends StatelessWidget {
  const RpgCreatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Creador de Personaje RPG',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      // Las tres pantallas reciben este mismo objeto y comparten sus datos.
      home: Screen1Identity(character: CharacterData()),
    );
  }
}
