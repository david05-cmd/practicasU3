// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
import 'package:flutter/material.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Formulario', el cual puede cambiar su estado dinámicamente durante su ejecución.
class Formulario extends StatefulWidget {
  // Crea y asocia el estado mutable ('Disenio') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

// --- CLASE DE ESTADO Y LÓGICA ---
// Contiene las variables de control, métodos de validación y la construcción visual del formulario.
class Disenio extends State<Formulario> {
  // Llave global única que permite identificar, acceder y validar el estado completo del widget Form.
  final _keyForm = GlobalKey<FormState>();

  // --- MÉTODO DE VALIDACIÓN PERSONALIZADO ---
  // Función que evalúa el texto ingresado en el campo 'Nombre'. Retorna un mensaje de error (String) o null si es válido.
  String? _validarNombre(String? valor) {
    // Verifica si el campo está nulo o vacío.
    if (valor == null || valor.isEmpty) {
      return 'Ingresa la edad';
    }
    // Define una expresión regular que solo acepta letras mayúsculas y minúsculas (sin espacios ni números).
    final expresion = RegExp(r'^[a-zA-Z]+$');
    // Si el texto ingresado no cumple con la expresión regular, retorna un mensaje de error.
    if (!expresion.hasMatch(valor)) {
      return 'Ingresa un dato';
    }
    // Retorna null indicando que el dato pasó todas las validaciones correctamente.
    return null;
  }

  // --- CONSTRUCCIÓN DE LA INTERFAZ GRÁFICA ---
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura visual básica de la pantalla (barra superior y cuerpo).
    return Scaffold(
      // Barra superior de la aplicación.
      appBar: AppBar(
        title: Text('Validaciones'),
        backgroundColor: const Color.fromARGB(255, 211, 246, 246),
      ),
      // Cuerpo de la pantalla con un margen interno (padding) de 15 píxeles en todos sus lados.
      body: Padding(
        padding: EdgeInsets.all(15),
        // Contenedor Form que agrupa los campos de texto y los vincula con la llave '_keyForm'.
        child: Form(
          key: _keyForm,
          // Columna que organiza los elementos hijos de forma vertical.
          child: Column(
            // Centra los elementos verticalmente en la pantalla.
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- CAMPO DE TEXTO 1: NOMBRE ---
              TextFormField(
                // Asigna la función '_validarNombre' para verificar este campo al validar el formulario.
                validator: _validarNombre,
                decoration: InputDecoration(
                  labelText: 'Nombre',
                  hintText: 'Ingresa un Nombre',
                  border: OutlineInputBorder(),
                ),
              ),
              // Espaciador vertical de 8 píxeles.
              SizedBox(height: 8),
              // --- CAMPO DE TEXTO 2: EDAD ---
              TextFormField(
                // Función de validación anónima definida directamente dentro del campo.
                validator: (valor) {
                  // Verifica que el campo no esté vacío.
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa la edad';
                  }
                  // Expresión regular que solo permite dígitos numéricos del 0 al 9.
                  final expresion = RegExp(r'^[0-9]+$');
                  // Comprueba si el valor coincide con la expresión regular numérica.
                  if (!expresion.hasMatch(valor)) {
                    return 'Ingresa un dato numerico';
                  }
                  // Retorna null si la edad es válida.
                  return null;
                },
                decoration: InputDecoration(
                  labelText: 'Edad',
                  hintText: 'Ingresa la edad',
                  border: OutlineInputBorder(),
                ),
              ),
              // Espaciador vertical de 8 píxeles.
              SizedBox(height: 8),
              // --- BOTÓN DE ENVÍO ---
              // SizedBox que obliga al botón a ocupar todo el ancho disponible de la pantalla.
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  // Acción que se ejecuta al presionar el botón.
                  onPressed: () {
                    // Ejecuta todos los 'validator' del Form. Si todos retornan null, entra al 'if'.
                    if (_keyForm.currentState?.validate() ?? false) {
                    } else {
                      // Si algún campo falla la validación, muestra una barra emergente inferior (SnackBar) con un aviso.
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Ingresa los datos correctos')),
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
    );
  }
}
