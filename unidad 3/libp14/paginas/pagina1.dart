// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales de Material Design.
import 'package:flutter/material.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Pagina1', correspondiente a la primera opción del menú lateral (Drawer).
class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});
  // Crea y asocia la clase de estado mutable ('Disenio') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

// --- CLASE DE ESTADO Y LÓGICA ---
// Contiene la llave de validación del formulario y la estructura visual de esta pantalla.
class Disenio extends State<Pagina1> {
  // Llave global única que permite identificar, acceder y validar el estado del widget Form.
  final _keyForm = GlobalKey<FormState>();

  // --- CONSTRUCCIÓN DE LA INTERFAZ GRÁFICA ---
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona el esqueleto visual básico de la pantalla (barra superior y cuerpo).
    return Scaffold(
      // --- BARRA SUPERIOR ---
      appBar: AppBar(title: Text('Validacion telefono')),
      // --- CUERPO DE LA PANTALLA ---
      // Centra el contenido principal dentro del área disponible.
      body: Center(
        // Añade un margen externo de 20 píxeles alrededor de la tarjeta.
        child: Padding(
          padding: EdgeInsets.all(20),
          // --- TARJETA CONTENEDORA (CARD) ---
          // Crea un contenedor elevado con sombra y esquinas redondeadas.
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
            // Margen interno de 15 píxeles dentro de la tarjeta.
            child: Padding(
              padding: const EdgeInsets.all(15),
              // Organiza los elementos del formulario en una columna vertical.
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- FORMULARIO DE VALIDACIÓN ---
                  Form(
                    key: _keyForm,
                    // Campo de entrada de texto con validación integrada para teléfonos.
                    child: TextFormField(
                      // Función que evalúa el texto ingresado al validar el formulario.
                      validator: (valor) {
                        // Verifica si el campo está nulo o vacío.
                        if (valor == null || valor.isEmpty) {
                          return 'Ingresa la edad';
                        }
                        // Expresión regular que exige el prefijo '+52' seguido exactamente de 10 dígitos numéricos.
                        final expresion = RegExp(r'^\+52\d{10}$');
                        // Comprueba si el texto ingresado cumple con el formato telefónico especificado.
                        if (!expresion.hasMatch(valor)) {
                          return 'Ingresa un dato numerico';
                        }
                        // Retorna null si el número telefónico es válido.
                        return null;
                      },
                      decoration: InputDecoration(
                        labelText: 'Numero telefonico',
                        hintText: 'Ingresa un numero telefonico',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  // Espaciador vertical de 8 píxeles.
                  SizedBox(height: 8),
                  // --- BOTÓN DE VERIFICACIÓN ---
                  // SizedBox que obliga al botón a ocupar todo el ancho disponible de la tarjeta.
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      // Acción que se ejecuta al presionar el botón 'Aceptar'.
                      onPressed: () {
                        // Ejecuta la validación del formulario. Si es válida, muestra confirmación; si falla, muestra error.
                        if (_keyForm.currentState?.validate() ?? false) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Numero valido')),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Ingresa los datos correctos'),
                            ),
                          );
                        }
                      },
                      child: Text('Aceptar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
