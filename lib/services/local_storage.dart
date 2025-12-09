// ملف: lib/services/local_storage.dart

/// خدمة تخزين محلية بسيطة
class LocalStorage {
  // Singleton pattern
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();

  // تخزين البيانات في الذاكرة
  final Map<String, dynamic> _storage = {};

  /// حفظ قيمة
  void set(String key, dynamic value) {
    _storage[key] = value;
    print('💾 تم حفظ: $key = $value');
  }

  /// جلب قيمة
  dynamic get(String key) {
    return _storage[key];
  }

  /// جلب قيمة مع افتراضي
  dynamic getOr(String key, dynamic defaultValue) {
    return _storage[key] ?? defaultValue;
  }

  /// حذف قيمة
  void remove(String key) {
    _storage.remove(key);
    print('🗑️ تم حذف: $key');
  }

  /// التحقق من وجود مفتاح
  bool has(String key) {
    return _storage.containsKey(key);
  }

  /// مسح جميع البيانات
  void clear() {
    _storage.clear();
    print('🧹 تم مسح جميع البيانات');
  }
}

// نسخة عامة للاستخدام في التطبيق
final localStorage = LocalStorage();