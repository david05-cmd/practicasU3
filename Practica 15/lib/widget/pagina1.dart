// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/material.dart';
// Importa las vistas locales correspondientes a las opciones de agregar y mostrar datos.
import 'package:flutter_application_4/vistas/agregar.dart';
import 'package:flutter_application_4/vistas/mostrardatos.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Pagina1', que gestiona la navegación principal mediante un menú lateral.
class Pagina1 extends StatefulWidget {
  // Constructor constante de la clase que recibe una llave (key) opcional.
  const Pagina1({super.key});
  // Crea y asocia la clase de estado mutable ('Disenio') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

// --- CLASE DE ESTADO Y LÓGICA ---
// Controla el índice de la vista seleccionada, los títulos dinámicos y la construcción del Drawer.
class Disenio extends State<Pagina1> {
  // Variable de estado que almacena la posición de la vista activa (inicia en 0).
  int _index = 0;
  // Lista de títulos que cambiarán dinámicamente en el AppBar según la vista seleccionada.
  final List<String> _titulos = ['Mostrar datos', 'Agregar'];
  // Lista que contiene las instancias de los widgets de cada pantalla (índices 0 y 1).
  final List<Widget> _paginas = [Mostrardatos(), Agregar()];

  // --- MÉTODO PARA CAMBIAR DE VISTA ---
  // Actualiza el índice seleccionado y redibuja la interfaz mediante setState.
  void _hacerClick(int index) {
    setState(() {
      _index = index;
    });
  }

  // --- CONSTRUCCIÓN DE LA INTERFAZ GRÁFICA ---
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura base de la pantalla (AppBar, Drawer y cuerpo).
    return Scaffold(
      // --- BARRA SUPERIOR ---
      appBar: AppBar(
        // Muestra el título correspondiente a la pantalla activa desde la lista '_titulos'.
        title: Text(
          _titulos[_index],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
        elevation: 0,
      ),
      // Color de fondo general de la pantalla.
      backgroundColor: Colors.blue,
      // --- MENÚ LATERAL DESPLEGABLE (DRAWER) ---
      drawer: Drawer(
        // ListView permite desplazar los elementos del menú verticalmente.
        child: ListView(
          padding: EdgeInsets.all(5),
          children: [
            // --- ENCABEZADO DEL MENÚ LATERAL ---
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              // Organiza verticalmente el logotipo y los textos informativos del encabezado.
              child: Column(
                children: [
                  // Contenedor de tamaño fijo que recorta la imagen en forma circular (ClipOval).
                  Container(
                    width: 50,
                    height: 50,
                    child: ClipOval(child: Image.asset('images/Logo.png')),
                  ),
                  SizedBox(width: 20, height: 20),
                  // Fila horizontal que distribuye el área y el nombre del autor.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [Text('Informatica'), Text('Oscar Alvarez')],
                  ),
                  SizedBox(height: 3),
                  Text('Desarrollo Aplicaciones Moviles'),
                ],
              ),
            ),
            // --- OPCIÓN 1 DEL MENÚ: MOSTRAR ---
            ListTile(
              leading: Icon(Icons.remove_red_eye),
              title: Text('Mostrar'),
              onTap: () {
                // Cambia al índice 0 (Mostrardatos) y cierra el menú lateral.
                _hacerClick(0);
                Navigator.pop(context);
              },
            ),
            // --- OPCIÓN 2 DEL MENÚ: AGREGAR ---
            ListTile(
              leading: Icon(Icons.add),
              title: Text('Agregar'),
              onTap: () {
                // Cambia al índice 1 (Agregar) y cierra el menú lateral.
                _hacerClick(1);
                Navigator.pop(context);
              },
            ),
            // --- OPCIÓN 3 DEL MENÚ: CERRAR ---
            ListTile(
              leading: Icon(Icons.close, color: Colors.red),
              title: Text('Cerrar', style: TextStyle(color: Colors.red)),
              onTap: () {
                // Únicamente cierra el menú lateral desplegable sin cambiar de vista.
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      // --- CUERPO DE LA PANTALLA ---
      // Muestra dinámicamente el widget correspondiente al índice activo dentro de la lista '_paginas'.
      body: _paginas[_index],
    );
  }
}
