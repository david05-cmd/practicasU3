// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
import 'package:flutter/material.dart';
// Importa el archivo local donde se encuentra definida la pantalla o widget 'Formulario'.
import 'package:flutter_application_1/widget/formulario.dart';

// --- PUNTO DE ENTRADA DE LA APLICACIÓN ---
// Función principal que se ejecuta al iniciar la app y monta el widget raíz (MyApp).
void main() {
  runApp(const MyApp());
}

// --- WIDGET RAÍZ DE LA APLICACIÓN ---
// Define la clase MyApp como un StatelessWidget (un widget sin estado interno que no cambia por sí solo).
class MyApp extends StatelessWidget {
  // Constructor constante de la clase que recibe una llave (key) opcional para identificar el widget.
  const MyApp({super.key});

  // --- CONSTRUCCIÓN DE LA INTERFAZ ---
  // Método obligatorio que dibuja y configura la estructura base de la aplicación.
  @override
  Widget build(BuildContext context) {
    // Retorna MaterialApp, que envuelve toda la app con configuraciones globales de diseño y navegación.
    return MaterialApp(
      // Oculta la etiqueta roja de "DEBUG" que aparece por defecto en la esquina superior derecha.
      debugShowCheckedModeBanner: false,
      // Establece el widget 'Formulario' como la pantalla inicial que verá el usuario al abrir la app.
      home: Formulario(),
    );
  }
}
