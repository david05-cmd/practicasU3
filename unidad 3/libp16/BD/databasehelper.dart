import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'dart:async';
import 'dart:io';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// Clase encargada de administrar la base de datos SQLite.
class Databasehelper {
  // Crea una única instancia de la clase para evitar múltiples conexiones.
  static final Databasehelper _instancia = Databasehelper._internal();

  // Constructor que devuelve siempre la misma instancia de la clase.
  factory Databasehelper() => _instancia;

  // Constructor privado para evitar crear instancias desde fuera de la clase.
  Databasehelper._internal();

  // Variable que almacena la conexión a la base de datos.
  Database? _database;

  // Getter que permite acceder a la base de datos.
  // Si todavía no existe una conexión, llama al método _initDB().
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // Método encargado de inicializar y configurar la base de datos.
  Future<Database> _initDB() async {
    // Comprueba si la aplicación se ejecuta en Windows, macOS o Linux.
    // Si es así, configura SQLite para funcionar mediante FFI.
    if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      SqflitePlugin();
      databaseFactory = databaseFactoryFfi;
    }

    // Obtiene la ruta donde se almacenarán las bases de datos.
    final dbpath = await databaseFactory.getDatabasesPath();

    // Une la ruta con el nombre del archivo de la base de datos.
    final path = join(dbpath, 'agendaDB.db');

    // Abre la base de datos o la crea si todavía no existe.
    // Se establece la versión 1 de la base de datos.
    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,

        // Este bloque se ejecuta cuando se crea la base de datos por primera vez.
        onCreate: (db, version) async {
          // Crea la tabla usuarios para almacenar las cuentas de los usuarios.
          await db.execute('''
            CREATE TABLE usuarios(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              usuario TEXT NOT NULL,
              correo TEXT NOT NULL,
              password TEXT NOT NULL
            )
          ''');

          // Crea la tabla datos para almacenar la información personal.
          await db.execute('''
            CREATE TABLE datos(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              nombre TEXT NOT NULL,
              telefono TEXT NOT NULL,
              id_usuario INTEGER UNIQUE,
              FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
              ON DELETE CASCADE
            )
          ''');
        },
      ),
    );
  }

  // MÉTODO INSERTAR USUARIO
  // Registra un usuario y sus datos personales en ambas tablas.
  Future<int> isertarUsuario(
    String usuario,
    String correo,
    String password,
    String nombre,
    String telefono,
  ) async {
    // Obtiene la conexión a la base de datos.
    final db = await database;

    // Inicia una transacción para ejecutar las dos inserciones.
    // Si alguna falla, se cancelan los cambios realizados.
    return await db.transaction((txn) async {
      // Inserta los datos de acceso en la tabla usuarios.
      // Guarda el ID generado automáticamente.
      final idusuario = await txn.insert('usuarios', {
        'usuario': usuario,
        'correo': correo,
        'password': password,
      });

      // Inserta los datos personales en la tabla datos.
      // Relaciona el registro con el usuario mediante su ID.
      await txn.insert('datos', {
        'nombre': nombre,
        'telefono': telefono,
        'id_usuario': idusuario,
      });

      // Devuelve el ID del usuario que acaba de registrarse.
      return idusuario;
    });
  }

  // MÉTODO ELIMINAR USUARIO
  // Elimina un usuario de la tabla usuarios utilizando su ID.
  Future<int> eliminarUsuario(int id) async {
    // Obtiene la conexión a la base de datos.
    final db = await database;

    // Elimina el registro cuyo ID coincida con el recibido.
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }

  // MÉTODO MODIFICAR USUARIO
  // Actualiza los datos de acceso y la información personal del usuario.
  Future<void> modificarUsuario(
    int id,
    String usuario,
    String correo,
    String password,
    String nombre,
    String telefono,
  ) async {
    // Obtiene la conexión a la base de datos.
    final db = await database;

    // Inicia una transacción para actualizar ambas tablas.
    await db.transaction((txn) async {
      // Actualiza el nombre de usuario, correo y contraseña.
      // Solo modifica el registro que tenga el ID recibido.
      await txn.update(
        'usuarios',
        {'usuario': usuario, 'correo': correo, 'password': password},
        where: 'id= ?',
        whereArgs: [id],
      );

      // Actualiza el nombre y teléfono en la tabla datos.
      // Guarda la cantidad de registros que fueron modificados.
      final idAmodificar = await txn.update(
        'datos',
        {'nombre': nombre, 'telefono': telefono},
        where: 'id = ?',
        whereArgs: [id],
      );

      // Comprueba si no se modificó ningún registro.
      // Actualmente no realiza ninguna acción si no encuentra datos.
      if (idAmodificar == 0) {}
    });
  }

  // MÉTODO OBTENER USUARIOS
  // Consulta los registros de las tablas usuarios y datos.
  Future<List> obtenerUsuarios() async {
    // Obtiene la conexión a la base de datos.
    final db = await database;

    // Ejecuta una consulta SQL utilizando INNER JOIN
    // para relacionar los registros de ambas tablas.
    return await db.rawQuery('''
      SELECT
        u.id,
        u.usuario,
        u.correo,
        u.password,
        d.id AS id_datos,
        d.nombre,
        d.telefono,
        d.id_usuario
      FROM usuarios u
      INNER JOIN datos d
      ON u.id = d.id_usuario
      ORDER BY u.id DESC
    ''');
  }
}
