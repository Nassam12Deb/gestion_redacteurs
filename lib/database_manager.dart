import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'Modele/redacteur.dart';

class DatabaseManager {
  static Database? _database;
  static const String _tableName = 'redacteurs';

  // Singleton pattern pour s'assurer qu'il n'y a qu'une seule instance
  static final DatabaseManager _instance = DatabaseManager._internal();
  factory DatabaseManager() => _instance;
  DatabaseManager._internal();

  // Getter pour la base de données
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  // Initialisation de la base de données
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'redacteurs.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  // Création de la table
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom TEXT NOT NULL,
        prenom TEXT NOT NULL,
        email TEXT NOT NULL
      )
    ''');
  }

  // Méthode d'initialisation publique
  Future<void> initialisation() async {
    await database;
  }

  // Récupérer tous les rédacteurs
  Future<List<Redacteur>> getAllRedacteurs() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_tableName);

    return List.generate(maps.length, (i) {
      return Redacteur.fromMap(maps[i]);
    });
  }

  // Insérer un rédacteur
  Future<int> insertRedacteur(Redacteur redacteur) async {
    try {
      final db = await database;
      return await db.insert(_tableName, redacteur.toMap());
    } catch (e) {
      print('Erreur lors de l\'insertion: $e');
      return -1;
    }
  }

  // Mettre à jour un rédacteur
  Future<int> updateRedacteur(Redacteur redacteur) async {
    try {
      final db = await database;
      return await db.update(
        _tableName,
        redacteur.toMap(),
        where: 'id = ?',
        whereArgs: [redacteur.id],
      );
    } catch (e) {
      print('Erreur lors de la mise à jour: $e');
      return -1;
    }
  }

  // Supprimer un rédacteur
  Future<int> deleteRedacteur(int id) async {
    final db = await database;
    return await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Fermer la base de données
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}