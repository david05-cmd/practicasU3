// Ignora las advertencias del analizador de Dart relacionadas con campos privados no utilizados (como '_cargando').
// ignore_for_file: unused_field
// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
import 'package:flutter/material.dart';
// Importa la clase auxiliar local encargada de gestionar las consultas y modificaciones en la base de datos.
import 'package:flutter_application_4/base_datos/databasehelper.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Mostrardatos', correspondiente a la pantalla que lista, edita y elimina usuarios.
class Mostrardatos extends StatefulWidget {
  // Crea y asocia la clase de estado mutable ('Disenio') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Disenio();
  }
}

// --- CLASE DE ESTADO Y LÓGICA ---
// Gestiona la lista de usuarios obtenidos de la base de datos y las operaciones CRUD (Leer, Actualizar, Eliminar).
class Disenio extends State<Mostrardatos> {
  // --- CICLO DE VIDA DEL WIDGET ---
  // Método que se ejecuta automáticamente una sola vez cuando se inserta el widget en pantalla.
  void initState() {
    super.initState();
    // Llama a la función para cargar los registros desde la base de datos al iniciar la vista.
    _cargarDatos();
  }

  // --- VARIABLES DE ESTADO ---
  // Lista dinámica que almacenará los registros de usuarios traídos de la base de datos.
  var _usuarios = [];
  // Bandera booleana para controlar el estado de carga inicial.
  bool _cargando = true;

  // --- MÉTODO PARA CONSULTAR DATOS (READ) ---
  // Obtiene los usuarios desde Databasehelper de forma asíncrona y actualiza la interfaz.
  Future<void> _cargarDatos() async {
    final datos = await Databasehelper().obtenerUsuarios();
    setState(() {
      _usuarios = datos;
      _cargando = false;
    });
  }

  // --- MÉTODO PARA ACTUALIZAR DATOS (UPDATE) ---
  // Muestra un cuadro de diálogo con campos de texto para editar los datos de un usuario existente.
  Future<void> _modificarUsuario(
    int id,
    String usuario,
    String correo,
    String password,
  ) async {
    // Controladores locales para capturar los nuevos valores ingresados en el diálogo.
    TextEditingController nuevoUsuario = TextEditingController();
    TextEditingController nuevoCorreo = TextEditingController();
    TextEditingController nuevoPassword = TextEditingController();

    // Despliega una ventana emergente (AlertDialog) sobre la pantalla actual.
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Usuario a modificar \n ¿Deseas modificar : "$usuario?'),
        content: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            // Columna que contiene los tres campos de texto con los valores actuales como etiquetas.
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nuevoCorreo,
                  decoration: InputDecoration(labelText: '$correo'),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: nuevoUsuario,
                  decoration: InputDecoration(labelText: '$usuario'),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: nuevoPassword,
                  decoration: InputDecoration(labelText: '$password'),
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
        // --- BOTONES DE ACCIÓN DEL DIÁLOGO ---
        actions: [
          TextButton(
            onPressed: () async {
              // Verifica que ninguno de los tres campos nuevos esté vacío.
              if (nuevoCorreo.text.isEmpty ||
                  nuevoUsuario.text.isEmpty ||
                  nuevoPassword.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Faltan datos'),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              } else {
                // Expresiones regulares para validar el formato del nuevo correo y el nuevo usuario (mayúsculas y números).
                final valcorreo = RegExp(
                  r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                );
                final valusuario = RegExp(r'^[A-Z0-9]+$');
                // Comprueba si el correo es válido.
                if (!valcorreo.hasMatch(nuevoCorreo.text)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Ingresa un correo válido'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  // Comprueba si el usuario es válido.
                } else if (!valusuario.hasMatch(nuevoUsuario.text)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Ingresa un usuario válido'),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  // Si todas las validaciones pasan, actualiza el registro en la base de datos por su ID.
                  await Databasehelper().modificarUsuario(
                    id,
                    nuevoUsuario.text,
                    nuevoCorreo.text,
                    nuevoPassword.text,
                  );
                  // Recarga la lista para reflejar los cambios en pantalla y muestra notificación.
                  _cargarDatos();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Usuario modificado'),
                      backgroundColor: Colors.orange,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              }
            },
            child: Text('Modificar'),
          ),
        ],
      ),
    );
  }

  // --- MÉTODO PARA ELIMINAR DATOS (DELETE) ---
  // Solicita confirmación mediante un diálogo y, si el usuario acepta, borra el registro de la base de datos.
  Future<void> _eliminarUsuario(int id, String usuario) async {
    // Espera la respuesta booleana (true o false) devuelta por Navigator.pop en el diálogo.
    final confirmacion = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirmar eliminiacion'),
        content: Text('¿Deseas eliminar: "$usuario?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancelar', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
    // Si el usuario presionó 'Eliminar', borra el registro, actualiza la lista y muestra aviso.
    if (confirmacion == true) {
      await Databasehelper().eliminarUsuario(id);
      _cargarDatos();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Usuario eliminado'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // --- CONSTRUCCIÓN DE LA INTERFAZ GRÁFICA ---
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona el contenedor base de la pantalla.
    return Scaffold(
      // --- LISTA DINÁMICA CON SEPARADORES ---
      // Construye elementos bajo demanda según la cantidad de usuarios almacenados en '_usuarios'.
      body: ListView.separated(
        // Define cómo se dibuja cada tarjeta de usuario en la posición 'index'.
        itemBuilder: (context, index) {
          final usuario = _usuarios[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(5),
            ),
            // ListTile organiza el ícono izquierdo, los textos centrales y los botones derechos.
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
              // Ícono de usuario dentro de un recuadro azul a la izquierda.
              leading: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Icon(Icons.person, color: Colors.white, size: 25),
              ),
              // Nombre de usuario en negrita como título principal.
              title: Text(
                usuario['usuario'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
              // Correo electrónico como subtítulo.
              subtitle: Text(
                usuario['correo'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.indigo,
                ),
              ),
              // --- BOTONES DE ACCIÓN POR REGISTRO (EDITAR Y ELIMINAR) ---
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Botón de lápiz para abrir el diálogo de edición pasando los datos actuales.
                  IconButton(
                    icon: Icon(Icons.edit),
                    color: Colors.blueAccent,
                    onPressed: () => _modificarUsuario(
                      usuario['id'] as int,
                      usuario['usuario'] as String,
                      usuario['correo'] as String,
                      usuario['password'] as String,
                    ),
                  ),
                  // Botón de bote de basura para confirmar y eliminar el registro.
                  IconButton(
                    icon: Icon(Icons.delete),
                    color: Colors.red,
                    onPressed: () => _eliminarUsuario(
                      usuario['id'] as int,
                      usuario['usuario'] as String,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        // Define un espacio vertical de 10 píxeles entre cada tarjeta de la lista.
        separatorBuilder: (context, index) => SizedBox(height: 10),
        // Indica el número total de elementos que tiene la lista.
        itemCount: _usuarios.length,
      ),
    );
  }
}
