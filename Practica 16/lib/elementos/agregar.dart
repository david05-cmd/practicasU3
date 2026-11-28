// Ignora las advertencias del analizador sobre el uso de BuildContext tras operaciones asíncronas y constructores sin llave.
// ignore_for_file: use_build_context_synchronously, use_key_in_widget_constructors

// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
import 'package:flutter/material.dart';
// Importa la clase auxiliar local encargada de gestionar la conexión y operaciones con la base de datos.
import 'package:flutter_application_5/BD/databasehelper.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Agregar', correspondiente a la vista de registro de nuevos usuarios en la base de datos.
class Agregar extends StatefulWidget {
  // Crea y asocia la clase de estado mutable ('Parte') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Parte();
  }
}

// --- CLASE DE ESTADO Y LÓGICA ---
// Contiene los controladores de texto, la lógica de inserción en base de datos y el formulario visual.
class Parte extends State<Agregar> {
  // --- MÉTODO ASÍNCRONO PARA GUARDAR EN BASE DE DATOS ---
  // Obtiene los valores escritos en los cinco campos, los inserta en SQLite y limpia el formulario.
  Future<void> _guardarRegistros() async {
    final usuario = _usuario.text;
    final correo = _correo.text;
    final password = _password.text;
    final nombre = _nombrecompleto.text;
    final telefono = _telefono.text;
    // Llama al método de inserción de la clase Databasehelper enviando todos los datos capturados.
    await Databasehelper().isertarUsuario(
      usuario,
      correo,
      password,
      nombre,
      telefono,
    );
    // Muestra una notificación emergente flotante de color verde confirmando el registro.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Usuario registrado'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
    // Limpia el texto de los cinco campos después de guardar el registro.
    _usuario.clear();
    _correo.clear();
    _password.clear();
    _nombrecompleto.clear();
    _telefono.clear();
  }

  // --- PALETA DE COLORES, CONTROLADORES Y VARIABLES DE ESTADO ---
  // Define los colores personalizados reutilizados en esta vista.
  final Color colorprincipal = Color.fromARGB(255, 2, 146, 146);
  final Color colorFondo = Color.fromARGB(255, 211, 211, 211);
  // Controladores para capturar y manipular el texto ingresado en cada campo del formulario.
  final TextEditingController _correo = TextEditingController();
  final TextEditingController _nombrecompleto = TextEditingController();
  final TextEditingController _usuario = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _telefono = TextEditingController();
  // Llave global única que permite identificar, acceder y validar el estado del widget Form.
  final _keyForm = GlobalKey<FormState>();
  // Variable booleana de estado para alternar entre ocultar o mostrar la contraseña.
  bool _ocultar = true;

  // --- CONSTRUCCIÓN DE LA INTERFAZ GRÁFICA ---
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona el contenedor base de la pantalla.
    return Scaffold(
      // SingleChildScrollView permite hacer desplazamiento vertical si el teclado cubre los campos.
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        // Contenedor Form vinculado a la llave '_keyForm' para validar todos los campos juntos.
        child: Form(
          key: _keyForm,
          // Columna que estira sus elementos hijos a todo el ancho disponible.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 15),
              // --- TARJETA DE ENCABEZADO INFORMATIVO ---
              Card(
                elevation: 8,
                color: colorprincipal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  // Fila horizontal que alinea el ícono y los textos descriptivos.
                  child: Row(
                    children: [
                      Icon(Icons.person_add, color: Colors.black, size: 25),
                      SizedBox(width: 25),
                      // Expanded evita desbordamientos de texto ocupando el espacio restante.
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Crear Registro en la base de datos'),
                            Text('Ingresa los datos correctos'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 5),
              // --- CAMPO DE TEXTO 1: CORREO ELECTRÓNICO ---
              TextFormField(
                controller: _correo,
                // Valida que no esté vacío y que cumpla con la expresión regular de un correo válido.
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa el correo';
                  }
                  final expresion = RegExp(
                    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                  );
                  if (!expresion.hasMatch(valor)) {
                    return 'Ingresa un correo válido';
                  }
                  return null;
                },
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Escribe un correo',
                  prefixIcon: Icon(Icons.email),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 5),
              // --- CAMPO DE TEXTO 2: USUARIO ---
              TextFormField(
                controller: _usuario,
                // Valida que no esté vacío y que contenga únicamente letras mayúsculas (A-Z).
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa el usuario';
                  }
                  final expresion = RegExp(r'^[A-Z]+$');
                  if (!expresion.hasMatch(valor)) {
                    return 'Solo se permiten letras mayúsculas ';
                  }
                  return null;
                },
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Escribe un usuario',
                  prefixIcon: Icon(Icons.person),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 5),
              // --- CAMPO DE TEXTO 3: NOMBRE COMPLETO ---
              TextFormField(
                controller: _nombrecompleto,
                // Valida que no esté vacío y que solo contenga letras (mayúsculas o minúsculas) y espacios.
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa el nombre';
                  }
                  final expresion = RegExp(r'^[A-Za-z ]+$');
                  if (!expresion.hasMatch(valor)) {
                    return 'Solo se permiten letras mayúsculas ';
                  }
                  return null;
                },
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Escribe un nombre',
                  prefixIcon: Icon(Icons.account_box_rounded),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 5),
              // --- CAMPO DE TEXTO 4: TELÉFONO ---
              TextFormField(
                controller: _telefono,
                // Valida que no esté vacío y que únicamente contenga dígitos numéricos del 0 al 9.
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa el telefono';
                  }
                  final expresion = RegExp(r'^[0-9]+$');
                  if (!expresion.hasMatch(valor)) {
                    return 'Solo se permiten numeros ';
                  }
                  return null;
                },
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Escribe un telefono',
                  prefixIcon: Icon(Icons.phone),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 5),
              // --- CAMPO DE TEXTO 5: CONTRASEÑA ---
              TextFormField(
                controller: _password,
                // Valida que no esté vacío y que solo contenga caracteres alfanuméricos.
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa la contraseña';
                  }
                  final expresion = RegExp(r'^[a-zA-Z0-9]+$');
                  if (!expresion.hasMatch(valor)) {
                    return 'Solo se permiten letras mayusculas';
                  }
                  return null;
                },
                // Oculta o muestra los caracteres según el estado de '_ocultar'.
                obscureText: _ocultar,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'Escribe un password',
                  prefixIcon: Icon(Icons.lock),
                  // Botón interactivo al final del campo para alternar la visibilidad de la contraseña.
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _ocultar = !_ocultar;
                      });
                    },
                    icon: Icon(
                      _ocultar ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: 8),
              // --- BOTÓN DE REGISTRO ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  // Ejecuta la validación; si es correcta guarda el registro, si falla muestra error rojo.
                  onPressed: () {
                    if (_keyForm.currentState?.validate() ?? false) {
                      _guardarRegistros();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Ingresa los datos correctos'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorprincipal,
                  ),
                  child: Text(
                    'Aceptar',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
