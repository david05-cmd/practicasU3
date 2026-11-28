// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes de diseño Material.
import 'package:flutter/material.dart';
// Importa los archivos locales correspondientes a las tres vistas o pantallas que se mostrarán en la navegación.
import 'package:flutter_application_2/partes/centro.dart';
import 'package:flutter_application_2/partes/derecho.dart';
import 'package:flutter_application_2/partes/izquierda.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Inicio', que necesita mantener un estado dinámico para cambiar entre pestañas.
class Inicio extends StatefulWidget {
  // Crea y vincula la clase de estado mutable ('Disenio') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

// --- CLASE DE ESTADO Y NAVEGACIÓN ---
// Gestiona el índice seleccionado de la barra inferior y actualiza la interfaz en pantalla.
class Disenio extends State<Inicio> {
  // Variable de estado que almacena la posición (índice) de la pestaña actualmente seleccionada (inicia en 0).
  int _index = 0;
  // --- CONSTRUCCIÓN DE LA INTERFAZ GRÁFICA ---
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona el esqueleto de la pantalla (AppBar, cuerpo central y barra de navegación inferior).
    return Scaffold(
      // --- BARRA SUPERIOR ---
      appBar: AppBar(
        title: Text('Practica 1'),
        backgroundColor: const Color.fromARGB(255, 211, 246, 246),
      ),
      // --- CUERPO DE LA PANTALLA (CAMBIO DE VISTAS) ---
      // Operador ternario anidado que decide qué widget mostrar según el valor actual de '_index':
      // Si es 0 muestra 'Izquierda', si es 1 muestra 'Centro', y de lo contrario (2) muestra 'Derecho'.
      body: _index == 0 ? Izquierda() : (_index == 1 ? Centro() : Derecho()),
      // --- BARRA DE NAVEGACIÓN INFERIOR ---
      bottomNavigationBar: BottomNavigationBar(
        // Lista de botones o pestañas que aparecen en la barra inferior (índices 0, 1 y 2 respectivamente).
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.phone), label: 'Numero'),
          BottomNavigationBarItem(icon: Icon(Icons.email), label: 'Correo'),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_rounded),
            label: 'Precios',
          ),
        ],
        // Indica a la barra cuál pestaña debe mostrarse resaltada como activa.
        currentIndex: _index,
        // Define el color del ícono y texto de la pestaña seleccionada.
        selectedItemColor: Colors.deepPurpleAccent,
        // Evento que se dispara cuando el usuario toca cualquiera de los ítems de la barra inferior.
        onTap: (index) {
          // setState notifica a Flutter que el estado cambió para que vuelva a dibujar la pantalla con la nueva vista.
          setState(() {
            _index = index;
          });
        },
      ),
    );
  }
}
