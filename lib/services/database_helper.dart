import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/profile_models.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('profile.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const integerType = 'INTEGER NOT NULL';

    // Create Profiles Table
    await db.execute('''
      CREATE TABLE profiles (
        id $idType,
        name $textType,
        email $textType,
        location $textType,
        followers $textType,
        following $textType,
        avatar_url $textType,
        about_me $textType
      )
    ''');

    // Create Work Experiences Table
    await db.execute('''
      CREATE TABLE work_experiences (
        id $idType,
        profile_id $integerType,
        role $textType,
        company $textType,
        duration $textType,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    // Create Educations Table
    await db.execute('''
      CREATE TABLE educations (
        id $idType,
        profile_id $integerType,
        degree $textType,
        school $textType,
        duration $textType,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    // Create Skills Table
    await db.execute('''
      CREATE TABLE skills (
        id $idType,
        profile_id $integerType,
        name $textType,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    // Create Languages Table
    await db.execute('''
      CREATE TABLE languages (
        id $idType,
        profile_id $integerType,
        name $textType,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    // Create Appreciations Table
    await db.execute('''
      CREATE TABLE appreciations (
        id $idType,
        profile_id $integerType,
        title $textType,
        subtitle $textType,
        year $textType,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    // Create Resumes Table
    await db.execute('''
      CREATE TABLE resumes (
        id $idType,
        profile_id $integerType,
        file_name $textType,
        file_size $textType,
        date_added $textType,
        FOREIGN KEY (profile_id) REFERENCES profiles (id) ON DELETE CASCADE
      )
    ''');

    // Populate Initial Premium Mock Data
    await _populateMockData(db);
  }

  Future _populateMockData(Database db) async {
    // Insert Primary Profile
    final profileId = await db.insert('profiles', {
      'name': 'Nguyen Van A',
      'email': '62xxxxx@st.utc2.edu.vn',
      'location': 'California, USA',
      'followers': '120k',
      'following': '23k',
      'avatar_url': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&auto=format&fit=crop&q=80',
      'about_me': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Lectus id commodo egestas metus interdum dolor.',
    });

    // Insert Work Experience
    await db.insert('work_experiences', {
      'profile_id': profileId,
      'role': 'Manager',
      'company': 'Amazon Inc',
      'duration': 'Jan 2015 - Feb 2022 • 5 Years',
    });

    // Insert Education
    await db.insert('educations', {
      'profile_id': profileId,
      'degree': 'Information Technology',
      'school': 'University of Oxford',
      'duration': 'Sep 2010 - Aug 2013 • 3 Years',
    });

    // Insert Skills
    final skills = ['Leadership', 'Teamwork', 'Visioner', 'Target oriented', 'Consistent'];
    for (var skill in skills) {
      await db.insert('skills', {
        'profile_id': profileId,
        'name': skill,
      });
    }

    // Insert Languages
    final languages = ['English', 'German', 'Spanish', 'Mandarin', 'Italy'];
    for (var lang in languages) {
      await db.insert('languages', {
        'profile_id': profileId,
        'name': lang,
      });
    }

    // Insert Appreciation
    await db.insert('appreciations', {
      'profile_id': profileId,
      'title': 'Wireless Symposium (RWS)',
      'subtitle': 'Young Scientist',
      'year': '2014',
    });

    // Insert Resume
    await db.insert('resumes', {
      'profile_id': profileId,
      'file_name': 'Jamet kudasi - CV - UI/UX Designer',
      'file_size': '867 Kb',
      'date_added': '14 Feb 2022 at 11:30 am',
    });
  }

  // --- Profiles CRUD ---
  Future<Profile?> getProfile() async {
    final db = await instance.database;
    final maps = await db.query('profiles', limit: 1);
    if (maps.isNotEmpty) {
      return Profile.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateProfile(Profile profile) async {
    final db = await instance.database;
    return db.update(
      'profiles',
      profile.toMap(),
      where: 'id = ?',
      whereArgs: [profile.id],
    );
  }

  // --- Work Experiences CRUD ---
  Future<List<WorkExperience>> getWorkExperiences(int profileId) async {
    final db = await instance.database;
    final result = await db.query(
      'work_experiences',
      where: 'profile_id = ?',
      whereArgs: [profileId],
    );
    return result.map((json) => WorkExperience.fromMap(json)).toList();
  }

  Future<int> insertWorkExperience(WorkExperience work) async {
    final db = await instance.database;
    return await db.insert('work_experiences', work.toMap());
  }

  Future<int> updateWorkExperience(WorkExperience work) async {
    final db = await instance.database;
    return await db.update(
      'work_experiences',
      work.toMap(),
      where: 'id = ?',
      whereArgs: [work.id],
    );
  }

  Future<int> deleteWorkExperience(int id) async {
    final db = await instance.database;
    return await db.delete(
      'work_experiences',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // --- Educations CRUD ---
  Future<List<Education>> getEducations(int profileId) async {
    final db = await instance.database;
    final result = await db.query(
      'educations',
      where: 'profile_id = ?',
      whereArgs: [profileId],
    );
    return result.map((json) => Education.fromMap(json)).toList();
  }

  Future<int> insertEducation(Education edu) async {
    final db = await instance.database;
    return await db.insert('educations', edu.toMap());
  }

  Future<int> updateEducation(Education edu) async {
    final db = await instance.database;
    return await db.update(
      'educations',
      edu.toMap(),
      where: 'id = ?',
      whereArgs: [edu.id],
    );
  }

  Future<int> deleteEducation(int id) async {
    final db = await instance.database;
    return await db.delete(
      'educations',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // --- Skills CRUD ---
  Future<List<Skill>> getSkills(int profileId) async {
    final db = await instance.database;
    final result = await db.query(
      'skills',
      where: 'profile_id = ?',
      whereArgs: [profileId],
    );
    return result.map((json) => Skill.fromMap(json)).toList();
  }

  Future<int> insertSkill(Skill skill) async {
    final db = await instance.database;
    return await db.insert('skills', skill.toMap());
  }

  Future<int> deleteSkill(int id) async {
    final db = await instance.database;
    return await db.delete(
      'skills',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> replaceSkills(int profileId, List<String> skillNames) async {
    final db = await instance.database;
    await db.transaction((txn) async {
      await txn.delete(
        'skills',
        where: 'profile_id = ?',
        whereArgs: [profileId],
      );
      for (var name in skillNames) {
        await txn.insert('skills', {
          'profile_id': profileId,
          'name': name,
        });
      }
    });
  }

  // --- Languages CRUD ---
  Future<List<Language>> getLanguages(int profileId) async {
    final db = await instance.database;
    final result = await db.query(
      'languages',
      where: 'profile_id = ?',
      whereArgs: [profileId],
    );
    return result.map((json) => Language.fromMap(json)).toList();
  }

  Future<int> insertLanguage(Language lang) async {
    final db = await instance.database;
    return await db.insert('languages', lang.toMap());
  }

  Future<int> deleteLanguage(int id) async {
    final db = await instance.database;
    return await db.delete(
      'languages',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> replaceLanguages(int profileId, List<String> langNames) async {
    final db = await instance.database;
    await db.transaction((txn) async {
      await txn.delete(
        'languages',
        where: 'profile_id = ?',
        whereArgs: [profileId],
      );
      for (var name in langNames) {
        await txn.insert('languages', {
          'profile_id': profileId,
          'name': name,
        });
      }
    });
  }

  // --- Appreciations CRUD ---
  Future<List<Appreciation>> getAppreciations(int profileId) async {
    final db = await instance.database;
    final result = await db.query(
      'appreciations',
      where: 'profile_id = ?',
      whereArgs: [profileId],
    );
    return result.map((json) => Appreciation.fromMap(json)).toList();
  }

  Future<int> insertAppreciation(Appreciation app) async {
    final db = await instance.database;
    return await db.insert('appreciations', app.toMap());
  }

  Future<int> updateAppreciation(Appreciation app) async {
    final db = await instance.database;
    return await db.update(
      'appreciations',
      app.toMap(),
      where: 'id = ?',
      whereArgs: [app.id],
    );
  }

  Future<int> deleteAppreciation(int id) async {
    final db = await instance.database;
    return await db.delete(
      'appreciations',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // --- Resumes CRUD ---
  Future<List<Resume>> getResumes(int profileId) async {
    final db = await instance.database;
    final result = await db.query(
      'resumes',
      where: 'profile_id = ?',
      whereArgs: [profileId],
    );
    return result.map((json) => Resume.fromMap(json)).toList();
  }

  Future<int> insertResume(Resume res) async {
    final db = await instance.database;
    return await db.insert('resumes', res.toMap());
  }

  Future<int> deleteResume(int id) async {
    final db = await instance.database;
    return await db.delete(
      'resumes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
