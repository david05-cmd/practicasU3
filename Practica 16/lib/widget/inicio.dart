// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
// ignore_for_file: file_names

import 'package:flutter/material.dart';
// Importa las vistas locales correspondientes a las secciones de agregar y mostrar registros.
import 'package:flutter_application_5/elementos/agregar.dart';
import 'package:flutter_application_5/elementos/mostrar.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Inicio', que gestionará el estado de la pestaña activa en la barra inferior.
class Inicio extends StatefulWidget {
  // Constructor constante de la clase que recibe una llave (key) opcional.
  const Inicio({super.key});
  // Crea y asocia la clase de estado mutable ('Disenio') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

// --- CLASE DE ESTADO Y NAVEGACIÓN ---
// Contiene los colores personalizados, los títulos dinámicos y la lógica de cambio de vista.
class Disenio extends State<Inicio> {
  // --- PALETA DE COLORES Y VARIABLES DE ESTADO ---
  // Define el color principal (verde azulado) y el color de fondo reutilizables en la interfaz.
  final Color colorprincipal = Color.fromARGB(255, 2, 146, 146);
  final Color colorFondo = Color.fromARGB(255, 211, 211, 211);
  // Lista de títulos que cambiarán dinámicamente en el AppBar según la pestaña seleccionada.
  final List<String> _titulos = ['Registro de personas', 'Mostrar personas'];
  // Variable de estado que almacena el índice de la pestaña actualmente seleccionada (inicia en 0).
  int _index = 0;

  // --- CONSTRUCCIÓN DE LA INTERFAZ GRÁFICA ---
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona el esqueleto visual básico de la pantalla (AppBar, cuerpo y barra inferior).
    return Scaffold(
      // --- BARRA SUPERIOR (APPBAR) ---
      appBar: AppBar(
        elevation: 8,
        centerTitle: false,
        // Organiza un título dinámico principal y un subtítulo fijo en una columna vertical.
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Muestra el título correspondiente al índice activo desde la lista '_titulos'.
            Text(
              _titulos[_index],
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Sistema Movil Con BD',
              style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        // Ícono decorativo de base de datos situado al inicio (izquierda) de la barra superior.
        leading: Padding(
          padding: EdgeInsets.all(5),
          child: Icon(Icons.storage_rounded, size: 20, color: Colors.black),
        ),
        backgroundColor: colorprincipal,
        foregroundColor: colorFondo,
      ),
      // --- CUERPO DE LA PANTALLA (CAMBIO DE VISTAS) ---
      // Operador ternario que muestra 'Agregar' si '_index' es 0, o 'Mostrar' si es 1.
      body: _index == 0 ? Agregar() : Mostrar(),
      // --- BARRA DE NAVEGACIÓN INFERIOR ---
      bottomNavigationBar: BottomNavigationBar(
        // Lista de botones o pestañas disponibles en la barra inferior (índices 0 y 1).
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.app_registration, color: colorprincipal),
            label: 'Registro',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.remove_red_eye, color: colorprincipal),
            label: 'Mostrar',
          ),
        ],
        // Indica cuál pestaña debe marcarse como activa actualmente.
        currentIndex: _index,
        // Color del texto de la pestaña seleccionada.
        selectedItemColor: Colors.black,
        // Evento que se dispara al tocar cualquiera de los ítems de la barra inferior.
        onTap: (index) {
          // setState actualiza el índice seleccionado y redibuja la pantalla con la vista elegida.
          setState(() {
            _index = index;
          });
        },
      ),
    );
  }
}