import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/work.dart';
import '../models/category.dart';

class AppProvider extends ChangeNotifier {
  static const _storageKey = 'safinatAlnajatData';
  final _uuid = const Uuid();

  List<Work> works = [];
  List<Work> trash = [];
  List<Category> categories = [];
  List<Category> deletedCategories = [];

  bool darkMode = false;
  String language = 'ar';
  String theme = 'ahlulbayt';

  String currentPage = 'home';

  List<Category> get activeCategories =>
      categories.where((c) => c.id != 'all').toList();

  // ===== التهيئة =====
  Future<void> init() async {
    _defaultCategories();
    await loadData();
    updateCategoryCounts();
    notifyListeners();
  }

  void _defaultCategories() {
    categories = [
      Category(id: 'all', name: 'جميع الأعمال', icon: 'fas fa-list', isDefault: true),
      Category(id: 'prayer', name: 'الصلاة', icon: 'fas fa-pray', isDefault: true),
      Category(id: 'dua', name: 'الدعاء', icon: 'fas fa-hands-praying', isDefault: true),
      Category(id: 'quran', name: 'القرآن', icon: 'fas fa-book-quran', isDefault: true),
      Category(id: 'fasting', name: 'الصيام', icon: 'fas fa-star-and-crescent', isDefault: true),
      Category(id: 'fiqh', name: 'مسائل فقهية', icon: 'fas fa-book', isDefault: true),
      Category(id: 'charity', name: 'صدقة', icon: 'fas fa-hand-holding-heart', isDefault: true),
      Category(id: 'adhkar', name: 'الأذكار', icon: 'fas fa-heart', isDefault: true),
      Category(id: 'visit', name: 'الزيارات', icon: 'fas fa-mosque', isDefault: true),
      Category(id: 'lecture', name: 'المحاضرات', icon: 'fas fa-microphone', isDefault: true),
    ];
  }

  // ===== التخزين المحلي =====
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      _addSampleData();
      return;
    }
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      works = (data['works'] as List?)
              ?.map((e) => Work.fromJson(e))
              .toList() ??
          [];
      trash = (data['trash'] as List?)
              ?.map((e) => Work.fromJson(e))
              .toList() ??
          [];
      final cats = (data['categories'] as List?)
          ?.map((e) => Category.fromJson(e))
          .toList();
      if (cats != null && cats.isNotEmpty) categories = cats;
      deletedCategories = (data['deletedCategories'] as List?)
              ?.map((e) => Category.fromJson(e))
              .toList() ??
          [];
      final s = data['settings'] as Map<String, dynamic>?;
      if (s != null) {
        darkMode = s['darkMode'] ?? false;
        language = s['language'] ?? 'ar';
        theme = s['theme'] ?? 'ahlulbayt';
      }
    } catch (_) {
      _addSampleData();
    }
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = {
      'works': works.map((e) => e.toJson()).toList(),
      'trash': trash.map((e) => e.toJson()).toList(),
      'categories': categories.map((e) => e.toJson()).toList(),
      'deletedCategories': deletedCategories.map((e) => e.toJson()).toList(),
      'settings': {
        'darkMode': darkMode,
        'language': language,
        'theme': theme,
      },
    };
    await prefs.setString(_storageKey, jsonEncode(data));
  }

  void _addSampleData() {
    final today = getTodayDate();
    works = [
      Work(
        id: _uuid.v4(),
        title: 'صلاة الفجر جماعة',
        category: 'prayer',
        date: today,
        time: '05:30',
        details: 'أداء صلاة الفجر في المسجد مع الجماعة والبقاء لذكر بعد الصلاة',
        notes: 'الاستيقاظ قبل الأذان بنصف ساعة للتهيؤ',
        status: 'completed',
        saved: true,
        loved: false,
      ),
      Work(
        id: _uuid.v4(),
        title: 'دعاء كميل ليلة الجمعة',
        category: 'dua',
        date: today,
        time: '21:00',
        details: 'قراءة دعاء كميل بنسبة كاملة مع الخشوع والتأمل في المعاني',
        notes: 'الوضوء قبل القراءة والبدء بالصلاة على محمد وآل محمد',
        status: 'in-progress',
        saved: true,
        loved: true,
      ),
      Work(
        id: _uuid.v4(),
        title: 'تلاوة جزء عم',
        category: 'quran',
        date: today,
        time: '08:00',
        details: 'تلاوة جزء عم كامل مع التدبر في الآيات',
        notes: 'البدء بالاستعاذة والبسملة والتجويد الجيد',
        status: 'completed',
        saved: false,
        loved: true,
      ),
    ];
    saveData();
  }

  // ===== إحصائيات =====
  void updateCategoryCounts() {
    for (final c in categories) {
      if (c.id == 'all') {
        c.count = works.length;
      } else {
        c.count = works.where((w) => w.category == c.id).length;
      }
    }
  }

  int get totalWorks => works.length;
  int get completedWorks => works.where((w) => w.status == 'completed').length;
  int get savedWorks => works.where((w) => w.saved).length;
  int get lovedWorks => works.where((w) => w.loved).length;

  Category? findCategory(String id) {
    try {
      return categories.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  String categoryName(String id) => findCategory(id)?.name ?? id;

  // ===== CRUD الأعمال =====
  Future<void> addWork(Work w) async {
    works.add(w);
    updateCategoryCounts();
    await saveData();
    notifyListeners();
  }

  Future<void> updateWork(Work w) async {
    final i = works.indexWhere((e) => e.id == w.id);
    if (i != -1) {
      works[i] = w;
      updateCategoryCounts();
      await saveData();
      notifyListeners();
    }
  }

  Future<void> toggleStatus(String id) async {
    final w = works.firstWhere((e) => e.id == id);
    w.status = w.status == 'completed' ? 'in-progress' : 'completed';
    await saveData();
    notifyListeners();
  }

  Future<void> toggleSaved(String id) async {
    final w = works.firstWhere((e) => e.id == id);
    w.saved = !w.saved;
    await saveData();
    notifyListeners();
  }

  Future<void> toggleLoved(String id) async {
    final w = works.firstWhere((e) => e.id == id);
    w.loved = !w.loved;
    await saveData();
    notifyListeners();
  }

  Future<void> moveToTrash(String id) async {
    final i = works.indexWhere((e) => e.id == id);
    if (i == -1) return;
    final w = works.removeAt(i);
    w.deletedDate = DateTime.now().toString();
    trash.add(w);
    updateCategoryCounts();
    await saveData();
    notifyListeners();
  }

  Future<void> restoreFromTrash(String id) async {
    final i = trash.indexWhere((e) => e.id == id);
    if (i == -1) return;
    final w = trash.removeAt(i);
    w.deletedDate = null;
    works.add(w);
    updateCategoryCounts();
    await saveData();
    notifyListeners();
  }

  Future<void> deletePermanently(String id) async {
    trash.removeWhere((e) => e.id == id);
    await saveData();
    notifyListeners();
  }

  Future<void> emptyTrash() async {
    trash.clear();
    await saveData();
    notifyListeners();
  }

  Future<void> restoreAllFromTrash() async {
    for (final w in trash) {
      w.deletedDate = null;
      works.add(w);
    }
    trash.clear();
    updateCategoryCounts();
    await saveData();
    notifyListeners();
  }

  // ===== CRUD الأقسام =====
  Future<void> addCategory(String name, String icon) async {
    final id = 'custom_${_uuid.v4().substring(0, 8)}';
    categories.add(Category(id: id, name: name, icon: icon));
    await saveData();
    notifyListeners();
  }

  Future<void> updateCategory(String id, String name, String icon) async {
    final c = categories.firstWhere((e) => e.id == id);
    c.name = name;
    final idx = categories.indexWhere((e) => e.id == id);
    categories[idx] = Category(
      id: c.id,
      name: name,
      icon: icon,
      isDefault: c.isDefault,
      count: c.count,
    );
    await saveData();
    notifyListeners();
  }

  Future<void> deleteCategory(String id) async {
    final c = findCategory(id);
    if (c == null || c.isDefault) return;
    categories.removeWhere((e) => e.id == id);
    c.count = 0;
    deletedCategories.add(c);
    for (final w in works.where((w) => w.category == id)) {
      w.category = 'all';
    }
    updateCategoryCounts();
    await saveData();
    notifyListeners();
  }

  Future<void> restoreDeletedCategory(String id) async {
    final i = deletedCategories.indexWhere((e) => e.id == id);
    if (i == -1) return;
    final c = deletedCategories.removeAt(i);
    categories.add(c);
    await saveData();
    notifyListeners();
  }

  Future<void> deleteCategoryPermanently(String id) async {
    deletedCategories.removeWhere((e) => e.id == id);
    await saveData();
    notifyListeners();
  }

  Future<void> emptyDeletedCategories() async {
    deletedCategories.clear();
    await saveData();
    notifyListeners();
  }

  Future<void> restoreAllDeletedCategories() async {
    categories.addAll(deletedCategories);
    deletedCategories.clear();
    await saveData();
    notifyListeners();
  }

  // ===== الإعدادات =====
  Future<void> setDarkMode(bool v) async {
    darkMode = v;
    await saveData();
    notifyListeners();
  }

  Future<void> setTheme(String t) async {
    theme = t;
    await saveData();
    notifyListeners();
  }

  Future<void> setLanguage(String l) async {
    language = l;
    await saveData();
    notifyListeners();
  }

  // ===== مساعدات =====
  String generateId() => _uuid.v4();

  String getTodayDate() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
  }

  String formatDate(String dateString) {
    try {
      final d = DateTime.parse(dateString);
      return '${d.year}/${d.month}/${d.day}';
    } catch (_) {
      return dateString;
    }
  }

  String randomMotivation() {
    final list = [
      'من ركب سفينة النجاة نجا، ومن تخلف عنها غرق وهلك',
      'وما توفيقي إلا بالله عليه توكلت وإليه أنيب',
      'إن الله لا يضيع أجر المحسنين',
      'ومن يتق الله يجعل له مخرجاً ويرزقه من حيث لا يحتسب',
      'استعينوا بالصبر والصلاة إن الله مع الصابرين',
      'إنما يوفى الصابرون أجرهم بغير حساب',
      'ربنا تقبل منا إنك أنت السميع العليم',
      'فاذكروني أذكركم واشكروا لي ولا تكفرون',
      'إن مع العسر يسراً',
    ];
    return list[Random().nextInt(list.length)];
  }

  String randomVerse() {
    final list = [
      'وَمَا تَوْفِيقِي إِلَّا بِاللَّهِ ۚ عَلَيْهِ تَوَكَّلْتُ وَإِلَيْهِ أُنِيبُ',
      'إِنَّ اللَّهَ لَا يُضِيعُ أَجْرَ الْمُحْسِنِينَ',
      'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا',
      'وَالَّذِينَ جَاهَدُوا فِينَا لَنَهْدِيَنَّهُمْ سُبُلَنَا',
      'رَبَّنَا تَقَبَّلْ مِنَّا ۖ إِنَّكَ أَنتَ السَّمِيعُ الْعَلِيمُ',
    ];
    return list[Random().nextInt(list.length)];
  }
}
