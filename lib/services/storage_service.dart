// lib/services/storage_service.dart

import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyFirstOpen = 'is_first_open';
  static const String _keySubscription = 'is_subscribed'; // Новый ключ

  static Future<bool> isFirstOpen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyFirstOpen) ?? true;
  }

  static Future<void> setFirstOpenFinished() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyFirstOpen, false);
  }

  // --- ЛОГИКА ПОДПИСКИ ---

  // Проверяем, куплена ли подписка
  static Future<bool> isSubscribed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySubscription) ?? false;
  }

  // Сохраняем статус покупки
  static Future<void> setSubscribed(bool status) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySubscription, status);
  }

  static const String _keyUserName = 'user_name';

  static Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName) ?? 'Атлет';
  }

  static Future<void> setUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, name);
  }
}