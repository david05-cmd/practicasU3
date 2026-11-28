// --- BLOQUE DE IMPORTACIONES ---
// Importa soporte FFI para ejecutar bases de datos SQLite en sistemas operativos de escritorio (Windows, macOS, Linux).
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

// Importa librerías nativas de Dart para programación asíncrona (Future) y detección de plataforma (Platform).
import 'dart:async';
import 'dart:io';

// Importa utilidades para construir rutas de archivos de forma segura y el paquete principal de SQLite para móviles.
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// --- CLASE GESTORA DE BASE DE DATOS (PATRÓN SINGLETON) ---
// Administra la conexión única a SQLite y proporciona los métodos CRUD para la tabla 'usuarios'.
class Databasehelper {
  // Crea una única instancia estática y privada de la clase para evitar múltiples conexiones abiertas.
  static final Databasehelper _instancia = Databasehelper._internal();
  // Constructor factory que siempre devuelve esa misma instancia única cuando se llama a Databasehelper().
  factory Databasehelper() => _instancia;
  // Constructor privado interno utilizado únicamente para inicializar la instancia estática.
  Databasehelper._internal();
  // Variable privada que guarda la referencia a la base de datos una vez abierta.
  Database? _database;
  // --- GETTER DE CONEXIÓN ---
  // Devuelve la base de datos existente; si aún no se ha abierto, la inicializa primero.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // --- INICIALIZACIÓN Y CREACIÓN DE TABLA ---
  // Configura el motor SQLite según la plataforma, define la ruta del archivo y crea la tabla si no existe.
  Future<Database> _initDB() async {
    // Si la app corre en computadora de escritorio, inicializa la fábrica FFI compatible con desktop.
    if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      SqflitePlugin();
      databaseFactory = databaseFactoryFfi;
    }
    // Obtiene la ruta predeterminada de bases de datos del dispositivo y une el nombre del archivo.
    final dbpath = await databaseFactory.getDatabasesPath();
    final path = join(dbpath, 'usuariosDB.db');
    // Abre o crea el archivo 'usuariosDB.db' en su versión 1.
    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        // Se ejecuta automáticamente la primera vez que se crea la base de datos para construir su estructura.
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE usuarios(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            usuario TEXT NOT NULL,
            correo TEXT NOT NULL,
            password TEXT NOT NULL
            )
            ''');
        },
      ),
    );
  }

  // --- OPERACIÓN CREATE (INSERTAR REGISTRO) ---
  // Inserta una nueva fila en la tabla 'usuarios' y retorna el ID autogenerado del nuevo registro.
  Future<int> isertarUsuario(
    String usuario,
    String correo,
    String password,
  ) async {
    final db = await database;
    return await db.insert('usuarios', {
      'usuario': usuario,
      'correo': correo,
      'password': password,
    });
  }

  // --- OPERACIÓN DELETE (ELIMINAR REGISTRO) ---
  // Elimina el registro de la tabla 'usuarios' cuyo 'id' coincida con el parámetro recibido.
  Future<int> eliminarUsuario(int id) async {
    final db = await database;
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }

  // --- OPERACIÓN UPDATE (ACTUALIZAR REGISTRO) ---
  // Actualiza los campos 'usuario', 'correo' y 'password' del registro identificado por su 'id'.
  Future<int> modificarUsuario(
    int id,
    String usuario,
    String correo,
    String password,
  ) async {
    final db = await database;
    return await db.update(
      'usuarios',
      {'usuario': usuario, 'correo': correo, 'password': password},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // --- OPERACIÓN READ (CONSULTAR REGISTROS) ---
  // Obtiene y retorna todos los registros almacenados en la tabla 'usuarios' como una lista de mapas.
  Future<List> obtenerUsuarios() async {
    final db = await database;
    return await db.query("usuarios");
  }
}
