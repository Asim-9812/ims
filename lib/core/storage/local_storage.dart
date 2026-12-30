import 'package:hive_flutter/hive_flutter.dart';

abstract class LocalStorage {
  Future<void> init();
  Future<void> put<T>(String boxName, String key, T value);
  T? get<T>(String boxName, String key, {T? defaultValue});
  Future<void> delete(String boxName, String key);
  Future<void> clearBox(String boxName);
}

class HiveLocalStorageImpl implements LocalStorage {
  @override
  Future<void> init() async {
    await Hive.initFlutter();
  }

  Future<Box<dynamic>> _openBox(String boxName) async {
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box(boxName);
    }
    return await Hive.openBox(boxName);
  }

  @override
  Future<void> put<T>(String boxName, String key, T value) async {
    final box = await _openBox(boxName);
    await box.put(key, value);
  }

  @override
  T? get<T>(String boxName, String key, {T? defaultValue}) {
    if (!Hive.isBoxOpen(boxName)) {
      return defaultValue;
    }
    final box = Hive.box(boxName);
    return box.get(key, defaultValue: defaultValue) as T?;
  }

  @override
  Future<void> delete(String boxName, String key) async {
    final box = await _openBox(boxName);
    await box.delete(key);
  }

  @override
  Future<void> clearBox(String boxName) async {
    final box = await _openBox(boxName);
    await box.clear();
  }
}
