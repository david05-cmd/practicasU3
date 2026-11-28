// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
import 'package:flutter/material.dart';
// Importa el archivo local donde se encuentra definida la pantalla o widget 'Pagina1'.
import 'package:flutter_application_4/widget/pagina1.dart';

// --- PUNTO DE ENTRADA DE LA APLICACIÓN ---
// Función principal que arranca la aplicación y monta el widget raíz (MyApp).
void main() {
  runApp(const MyApp());
}

// --- WIDGET RAÍZ DE LA APLICACIÓN ---
// Define la clase MyApp como un StatelessWidget (un widget estático sin estado interno mutable).
class MyApp extends StatelessWidget {
  // Constructor constante de la clase que recibe una llave (key) opcional para identificar el widget.
  const MyApp({super.key});
  // --- CONSTRUCCIÓN DE LA INTERFAZ ---
  // Método obligatorio que dibuja y configura la estructura base de la aplicación.
  @override
  Widget build(BuildContext context) {
    // Retorna MaterialApp, el contenedor principal que configura el tema y la navegación global.
    return MaterialApp(
      // Oculta la cinta roja de "DEBUG" que aparece por defecto en la esquina superior derecha.
      debugShowCheckedModeBanner: false,
      // Establece el widget 'Pagina1' como la pantalla inicial que se mostrará al abrir la app.
      home: Pagina1(),
    );
  }
}
