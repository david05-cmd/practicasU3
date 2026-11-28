// Ignora las advertencias del analizador sobre interpolación de cadenas innecesaria, uso de BuildContext tras operaciones asíncronas y campos privados no usados.
// ignore_for_file: unnecessary_string_interpolations, use_build_context_synchronously, unused_field

// --- BLOQUE DE IMPORTACIONES ---
// Importa el paquete principal de Flutter para utilizar los componentes visuales (Material Design).
import 'package:flutter/material.dart';
// Importa la clase auxiliar local encargada de gestionar las consultas y modificaciones en la base de datos.
import 'package:flutter_application_5/BD/databasehelper.dart';

// --- CLASE DEL WIDGET CON ESTADO (STATEFULWIDGET) ---
// Define el widget 'Mostrar', correspondiente a la vista que lista, consulta a detalle, edita y elimina registros.
class Mostrar extends StatefulWidget {
  // Constructor constante de la clase que recibe una llave (key) opcional.
  const Mostrar({super.key});
  // Crea y asocia la clase de estado mutable ('Parte') a este widget.
  @override
  State<StatefulWidget> createState() {
    return Parte();
  }
}

// --- CLASE DE ESTADO Y LÓGICA ---
// Administra la lista de usuarios obtenidos de SQLite y las operaciones CRUD (Leer, Actualizar, Eliminar).
class Parte extends State<Mostrar> {
  // --- PALETA DE COLORES ---
  // Define el color principal (verde azulado) y el color de fondo reutilizables en la vista.
  final Color colorprincipal = Color.fromARGB(255, 2, 146, 146);
  final Color colorFondo = Color.fromARGB(255, 211, 211, 211);
  // --- CICLO DE VIDA DEL WIDGET ---
  // Método que se ejecuta automáticamente una sola vez cuando se crea la pantalla.
  @override
  void initState() {
    super.initState();
    // Llama a la función para cargar los registros desde la base de datos al iniciar la vista.
    _cargarDatos();
  }

  // --- VARIABLES DE ESTADO ---
  // Lista tipada de mapas que almacenará los registros de usuarios traídos de la base de datos.
  List<Map<String, Object?>> _usuarios = [];
  // Bandera booleana para controlar el estado de carga inicial.
  bool _cargando = true;

  // --- MÉTODO PARA CONSULTAR DATOS (READ) ---
  // Obtiene los usuarios desde Databasehelper de forma asíncrona y actualiza la interfaz.
  Future<void> _cargarDatos() async {
    final datos = await Databasehelper().obtenerUsuarios();
    setState(() {
      _usuarios = List<Map<String, Object?>>.from(datos);
      _cargando = false;
    });
  }

  // --- MÉTODO PARA MOSTRAR DETALLES EN DIÁLOGO ---
  // Abre una ventana emergente (AlertDialog) con la información completa de la persona al tocar su tarjeta.
  void _mostrarDalog(
    String usuario,
    String nombre,
    String correo,
    String telefono,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Datos Generales \n Nombre de usuario $usuario?',
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            // Columna que muestra el nombre completo, correo y teléfono del usuario seleccionado.
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'El nombre completo es:\n $nombre',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'El correo es: \n $correo',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'El telefono es:\n $telefono',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Botón para cerrar la ventana emergente de detalles.
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cerrar", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // --- MÉTODO PARA ACTUALIZAR DATOS (UPDATE) ---
  // Muestra un cuadro de diálogo con cinco campos de texto para editar los datos de un usuario existente.
  Future<void> _modificarUsuario(
    int id,
    String usuario,
    String correo,
    String password,
    String nombre,
    String telefono,
  ) async {
    // Controladores locales para capturar los nuevos valores ingresados en el diálogo de edición.
    TextEditingController nuevoUsuario = TextEditingController();
    TextEditingController nuevoCorreo = TextEditingController();
    TextEditingController nuevoPassword = TextEditingController();
    TextEditingController nuevonombre = TextEditingController();
    TextEditingController nuevotelefono = TextEditingController();

    // Despliega la ventana emergente de edición sobre la pantalla actual.
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Usuario a modificar \n ¿Deseas modificar : "$usuario?'),
        content: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            // Columna que contiene los cinco campos de texto con los valores actuales como etiquetas.
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nuevoCorreo,
                  decoration: InputDecoration(
                    labelText: '$correo',
                    hintText: 'Ingresa el correo',
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: nuevoUsuario,
                  decoration: InputDecoration(
                    labelText: '$usuario',
                    hintText: 'Ingresa el usuario',
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: nuevoPassword,
                  decoration: InputDecoration(
                    labelText: '$password',
                    hintText: 'Ingresa la contraseña',
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: nuevonombre,
                  decoration: InputDecoration(
                    labelText: '$nombre',
                    hintText: 'Ingresa el nombre completo',
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: nuevotelefono,
                  decoration: InputDecoration(
                    labelText: '$telefono',
                    hintText: 'Ingresa el telefono',
                  ),
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
        // --- BOTÓN DE CONFIRMACIÓN DEL DIÁLOGO ---
        actions: [
          TextButton(
            onPressed: () async {
              // Verifica que ninguno de los cinco campos nuevos esté vacío.
              if (nuevoCorreo.text.isEmpty ||
                  nuevoUsuario.text.isEmpty ||
                  nuevoPassword.text.isEmpty ||
                  nuevonombre.text.isEmpty ||
                  nuevotelefono.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Faltan datos'),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              } else {
                // Expresiones regulares para validar el formato del nuevo correo y del nuevo usuario.
                final valcorreo = RegExp(
                  r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                );
                final valusuario = RegExp(r'^[A-Z0-9]+$');
                // Comprueba si el correo tiene un formato válido.
                if (!valcorreo.hasMatch(nuevoCorreo.text)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Ingresa un correo válido'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  // Comprueba si el usuario cumple con mayúsculas/números.
                } else if (!valusuario.hasMatch(nuevoUsuario.text)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Ingresa un usuario válido'),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  // Si las validaciones pasan, actualiza el registro completo en la base de datos por su ID.
                  await Databasehelper().modificarUsuario(
                    id,
                    nuevoUsuario.text,
                    nuevoCorreo.text,
                    nuevoPassword.text,
                    nuevonombre.text,
                    nuevotelefono.text,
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
      // --- EVALUACIÓN DE LISTA VACÍA O CON DATOS ---
      // Si la lista '_usuarios' está vacía muestra un aviso central; de lo contrario dibuja la lista de tarjetas.
      body: _usuarios.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Recuadro informativo cuando no existen registros guardados en SQLite.
                Container(
                  color: Color.fromARGB(255, 139, 194, 194),
                  width: double.infinity,
                  height: 100,
                  alignment: Alignment.center,
                  child: Text(
                    'Base de datos vacia',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            )
          // --- LISTA DINÁMICA CON SEPARADORES ---
          : ListView.separated(
              // Construye cada tarjeta de usuario según su posición 'index'.
              itemBuilder: (context, index) {
                final usuario = _usuarios[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(5),
                  ),
                  // ListTile organiza el ícono izquierdo, los datos centrales, los botones derechos y el toque general.
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 15,
                    ),
                    // Ícono de persona dentro de un recuadro con el color principal a la izquierda.
                    leading: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: colorprincipal,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Icon(Icons.person, color: Colors.white, size: 25),
                    ),
                    // Título que agrupa verticalmente el nombre de usuario y su correo electrónico.
                    title: Column(
                      children: [
                        Text(
                          usuario['usuario'].toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          usuario['correo'].toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: colorprincipal,
                          ),
                        ),
                      ],
                    ),
                    // Subtítulo que agrupa verticalmente el nombre completo y el número telefónico.
                    subtitle: Column(
                      children: [
                        Text(
                          usuario['nombre'].toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 12,
                            color: colorprincipal,
                          ),
                        ),
                        Text(
                          usuario['telefono'].toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 12,
                            color: colorprincipal,
                          ),
                        ),
                      ],
                    ),
                    // --- BOTONES DE ACCIÓN POR REGISTRO (EDITAR Y ELIMINAR) ---
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Botón de lápiz para abrir el diálogo de edición con los 5 campos del usuario.
                        IconButton(
                          icon: Icon(Icons.edit),
                          color: colorprincipal,
                          onPressed: () => _modificarUsuario(
                            usuario['id'] as int,
                            usuario['usuario'] as String,
                            usuario['correo'] as String,
                            usuario['password'] as String,
                            usuario['nombre'] as String,
                            usuario['telefono'] as String,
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
                    // Al tocar cualquier parte de la tarjeta, abre el diálogo con los detalles generales del usuario.
                    onTap: () {
                      _mostrarDalog(
                        usuario['usuario'].toString(),
                        usuario['nombre'].toString(),
                        usuario['correo'].toString(),
                        usuario['telefono'].toString(),
                      );
                    },
                  ),
                );
              },
              // Define un espacio vertical de 10 píxeles entre cada tarjeta de la lista.
              separatorBuilder: (context, index) => SizedBox(height: 10),
              // Indica la cantidad total de registros que contiene la lista.
              itemCount: _usuarios.length,
            ),
    );
  }
}
