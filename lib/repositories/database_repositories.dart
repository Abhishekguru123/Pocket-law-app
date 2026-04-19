import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../core/database/Database.dart';
import '../models/law_detail_structure.dart';

class LawRepo {
  // Singleton boilerplate
  LawRepo._privateConstructor();
  static final LawRepo _instance = LawRepo._privateConstructor();
  factory LawRepo() => _instance;

  // Stream controller to broadcast bookmark changes
  final StreamController<void> _bookmarksController = StreamController<void>.broadcast();

  /// Expose a broadcast stream so multiple widgets can listen
  Stream<void> get bookmarksStream => _bookmarksController.stream;

  // static const String _assetDbPath = 'assets/database/laws.db';
  // static const String _dbFileName = 'laws.db';

  // NOTE:
  // You already have DBHelper.instance in your project (imported above).
  // Use DBHelper.instance for queries to stay consistent.

  /// Internal helper to copy asset DB to documents directory on first run.
  /// If you already handle this in DBHelper, you can remove this method.
  // Future<void> ensureDbCopiedToDevice() async {
  //   try {
  //     Directory documentsDirectory = await getApplicationDocumentsDirectory();
  //     final dbPath = join(documentsDirectory.path, _dbFileName);
  //
  //     if (!File(dbPath).existsSync()) {
  //       ByteData data = await rootBundle.load(_assetDbPath);
  //       List<int> bytes =
  //       data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  //       await File(dbPath).writeAsBytes(bytes, flush: true);
  //     }
  //
  //     // Ensure bookmarks table exists (idempotent)
  //     final d = await DBHelper.instance;
  //     await d.execute('''
  //       CREATE TABLE IF NOT EXISTS bookmarks (
  //         id INTEGER PRIMARY KEY AUTOINCREMENT,
  //         section TEXT NOT NULL,
  //         category TEXT NOT NULL,
  //         UNIQUE(section, category)
  //       );
  //     ''');
  //   } catch (e) {
  //     // optionally log
  //     // print('ensureDbCopiedToDevice error: $e');
  //     rethrow;
  //   }
  // }

  void _notifyBookmarksChanged() {
    // push an event — listeners will rebuild
    try {
      _bookmarksController.add(null);
    } catch (_) {}
  }

  /// Get distinct categories from `laws` table
  Future<List<String>> getCategories() async {
    // ensure DB is available & bookmarks table created
    // await ensureDbCopiedToDevice();

    final d = await DBHelper.instance;
    final rows = await d.rawQuery('SELECT DISTINCT category FROM laws ORDER BY category;');
    return rows.map((r) => r['category'].toString()).toList();
  }

  /// Get all laws inside one category (case-insensitive match)
  Future<List<LawItem>> getByCategory(String category) async {
    final d = await DBHelper.instance;
    final normalized = category.trim().toLowerCase();

    final rows = await d.rawQuery(
      '''
      SELECT * FROM laws
      WHERE LOWER(trim(category)) = ?
      ORDER BY section
      ''',
      [normalized],
    );

    final bmRows = await d.rawQuery(
        'SELECT section FROM bookmarks WHERE LOWER(trim(category)) = ?', [normalized]);

    final Set<String> bookmarkedSections =
    bmRows.map((r) => r['section'].toString()).toSet();

    return rows
        .map((r) => LawItem.fromMap(r,
        bookmarked: bookmarkedSections.contains(r['section'].toString())))
        .toList();
  }

  /// Search by keyword across several fields. Optional `category` to limit search.
  Future<List<LawItem>> searchByKeyword(String keyword, {String? category}) async {
    if (keyword.trim().isEmpty) return [];

    final d = await DBHelper.instance;
    final q = keyword.trim().toLowerCase();
    final kw = '%$q%';

    final sql = '''
      SELECT * FROM laws
      WHERE (
        LOWER(COALESCE(official_definition, '')) LIKE ? OR
        LOWER(COALESCE(app_explanation, '')) LIKE ? OR
        LOWER(COALESCE(examples, '')) LIKE ? OR
        LOWER(COALESCE(category, '')) LIKE ? OR
        LOWER(COALESCE(section, '')) LIKE ?
      )
      ${category != null && category.trim().isNotEmpty ? 'AND LOWER(trim(category)) = ?' : ''}
      ORDER BY section COLLATE NOCASE
    ''';

    final args = [kw, kw, kw, kw, kw];
    if (category != null && category.trim().isNotEmpty) args.add(category.trim().toLowerCase());

    final rows = await d.rawQuery(sql, args);

    // Map bookmarks (so the UI shows bookmark icon correctly)
    final bmRows = await d.query('bookmarks');
    final bookmarkedKeys = bmRows.map((r) => '${r['section']}::${r['category']}').toSet();

    return rows.map((r) {
      final key = '${r['section'].toString()}::${r['category'].toString()}';
      return LawItem.fromMap(r, bookmarked: bookmarkedKeys.contains(key));
    }).toList();
  }

  /// Get bookmarked LawItems (full details)
  Future<List<LawItem>> getBookmarks() async {
    final d = await DBHelper.instance;
    final bm = await d.query('bookmarks');
    if (bm.isEmpty) return [];

    List<LawItem> list = [];
    for (var row in bm) {
      final section = row['section'];
      final category = row['category'];

      final law = await d.query('laws',
          where: 'section = ? AND category = ?', whereArgs: [section, category]);

      if (law.isNotEmpty) {
        list.add(LawItem.fromMap(law.first, bookmarked: true));
      }
    }
    return list;
  }

  /// Toggle bookmark for an item. If not present -> insert, else delete.
  Future<void> toggleBookmark(LawItem item) async {
    final d = await DBHelper.instance;

    final exists = await d.query('bookmarks',
        where: 'section = ? AND category = ?',
        whereArgs: [item.section, item.category]);

    if (exists.isEmpty) {
      await d.insert('bookmarks', {'section': item.section, 'category': item.category});
    } else {
      await d.delete('bookmarks',
          where: 'section = ? AND category = ?',
          whereArgs: [item.section, item.category]);
    }

    // notify listeners after change
    _notifyBookmarksChanged();
  }

  /// Optional: to be called when your app disposes (not usually required)
  void dispose() {
    try {
      _bookmarksController.close();
    } catch (_) {}
  }
  /// Fetch a single LawItem by exact section + category (case-insensitive).
  /// Returns null if not found.
  Future<LawItem?> getBySectionAndCategory(String section, String category) async {
    if (section.trim().isEmpty || category.trim().isEmpty) return null;

    final d = await DBHelper.instance;
    final sec = section.trim().toLowerCase();
    final cat = category.trim().toLowerCase();

    final rows = await d.rawQuery(
      '''
    SELECT * FROM laws
    WHERE LOWER(trim(section)) = ? AND LOWER(trim(category)) = ?
    LIMIT 1
    ''',
      [sec, cat],
    );

    if (rows.isEmpty) return null;

    // check bookmark existence for this specific pair
    final bm = await d.query(
      'bookmarks',
      where: 'LOWER(trim(section)) = ? AND LOWER(trim(category)) = ?',
      whereArgs: [sec, cat],
      limit: 1,
    );
    final bookmarked = bm.isNotEmpty;

    return LawItem.fromMap(rows.first, bookmarked: bookmarked);
  }


}
