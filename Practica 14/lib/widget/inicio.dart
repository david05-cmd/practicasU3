// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
import 'package:flutter/material.dart';
// Importa las tres pantallas o páginas locales entre las que navegará el menú lateral.
import 'package:flutter_application_3/paginas/pagina1.dart';
import 'package:flutter_application_3/paginas/pagina2.dart';
import 'package:flutter_application_3/paginas/pagina3.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Inicio', que gestionará el estado de la página seleccionada desde el menú lateral.
class Inicio extends StatefulWidget {
  // Crea y asocia la clase de estado mutable ('Disenio') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

// --- CLASE DE ESTADO Y LÓGICA ---
// Controla el índice de la vista activa y construye la estructura del menú desplegable (Drawer).
class Disenio extends State<Inicio> {
  // Variable de estado que guarda la posición de la página actual en la lista (inicia en 0).
  int _index = 0;
  // Lista que almacena las instancias de los widgets de cada pantalla (índices 0, 1 y 2).
  List<Widget> _paginas = [Pagina1(), Pagina2(), Pagina3()];

  // --- MÉTODO PARA CAMBIAR DE PÁGINA ---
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
        title: Text('Navigator Drawer'),
        backgroundColor: Colors.lightGreen,
      ),
      // Color de fondo general de la pantalla.
      backgroundColor: const Color.fromARGB(255, 179, 235, 181),
      // --- MENÚ LATERAL DESPLEGABLE (DRAWER) ---
      drawer: Drawer(
        // ListView permite desplazar los elementos del menú verticalmente si exceden el alto de pantalla.
        child: ListView(
          padding: EdgeInsets.all(5),
          children: [
            // --- ENCABEZADO DEL MENÚ LATERAL ---
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.lightGreen),
              // Organiza verticalmente el logotipo y los textos informativos del encabezado.
              child: Column(
                children: [
                  // Contenedor con tamaño fijo que recorta la imagen en forma circular (ClipOval).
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
            // --- OPCIÓN 1 DEL MENÚ: INICIO ---
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Inicio'),
              onTap: () {
                // Cambia al índice 0 (Pagina1) y cierra el menú lateral (Navigator.pop).
                _hacerClick(0);
                Navigator.pop(context);
              },
            ),
            // --- OPCIÓN 2 DEL MENÚ: PÁGINA 2 ---
            ListTile(
              leading: Icon(Icons.looks_two),
              title: Text('Pagina 2'),
              onTap: () {
                // Cambia al índice 1 (Pagina2) y cierra el menú lateral.
                _hacerClick(1);
                Navigator.pop(context);
              },
            ),
            // --- OPCIÓN 3 DEL MENÚ: PÁGINA 3 ---
            ListTile(
              leading: Icon(Icons.looks_3),
              title: Text('Pagina 3'),
              onTap: () {
                // Cambia al índice 2 (Pagina3) y cierra el menú lateral.
                _hacerClick(2);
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
