import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/storage_constants.dart';
import '../errors/exceptions.dart';

class StorageService {
  static SharedPreferences? _prefs;
  static Box? _cacheBox;
  
  // Initialize storage
  static Future<void> init() async {
    try {
      // Initialize SharedPreferences
      _prefs = await SharedPreferences.getInstance();
      
      // Initialize Hive
      await Hive.initFlutter();
      
      // Open cache box
      _cacheBox = await Hive.openBox(StorageConstants.boxCache);
    } catch (e) {
      throw CacheException('Failed to initialize storage: $e');
    }
  }
  
  // ========== SharedPreferences Methods ==========
  
  // Save string
  static Future<bool> saveString(String key, String value) async {
    try {
      return await _prefs!.setString(key, value);
    } catch (e) {
      throw CacheException('Failed to save string: $e');
    }
  }
  
  // Get string
  static String? getString(String key) {
    try {
      return _prefs!.getString(key);
    } catch (e) {
      throw CacheException('Failed to get string: $e');
    }
  }
  
  // Save bool
  static Future<bool> saveBool(String key, bool value) async {
    try {
      return await _prefs!.setBool(key, value);
    } catch (e) {
      throw CacheException('Failed to save bool: $e');
    }
  }
  
  // Get bool
  static bool? getBool(String key) {
    try {
      return _prefs!.getBool(key);
    } catch (e) {
      throw CacheException('Failed to get bool: $e');
    }
  }
  
  // Save int
  static Future<bool> saveInt(String key, int value) async {
    try {
      return await _prefs!.setInt(key, value);
    } catch (e) {
      throw CacheException('Failed to save int: $e');
    }
  }
  
  // Get int
  static int? getInt(String key) {
    try {
      return _prefs!.getInt(key);
    } catch (e) {
      throw CacheException('Failed to get int: $e');
    }
  }
  
  // Save double
  static Future<bool> saveDouble(String key, double value) async {
    try {
      return await _prefs!.setDouble(key, value);
    } catch (e) {
      throw CacheException('Failed to save double: $e');
    }
  }
  
  // Get double
  static double? getDouble(String key) {
    try {
      return _prefs!.getDouble(key);
    } catch (e) {
      throw CacheException('Failed to get double: $e');
    }
  }
  
  // Remove key
  static Future<bool> remove(String key) async {
    try {
      return await _prefs!.remove(key);
    } catch (e) {
      throw CacheException('Failed to remove key: $e');
    }
  }
  
  // Clear all data
  static Future<bool> clear() async {
    try {
      return await _prefs!.clear();
    } catch (e) {
      throw CacheException('Failed to clear storage: $e');
    }
  }
  
  // ========== Hive Methods (for complex objects) ==========
  
  // Save to Hive
  static Future<void> saveToHive(String key, dynamic value) async {
    try {
      await _cacheBox!.put(key, value);
    } catch (e) {
      throw CacheException('Failed to save to Hive: $e');
    }
  }
  
  // Get from Hive
  static dynamic getFromHive(String key) {
    try {
      return _cacheBox!.get(key);
    } catch (e) {
      throw CacheException('Failed to get from Hive: $e');
    }
  }
  
  // Delete from Hive
  static Future<void> deleteFromHive(String key) async {
    try {
      await _cacheBox!.delete(key);
    } catch (e) {
      throw CacheException('Failed to delete from Hive: $e');
    }
  }
  
  // Clear Hive box
  static Future<void> clearHive() async {
    try {
      await _cacheBox!.clear();
    } catch (e) {
      throw CacheException('Failed to clear Hive: $e');
    }
  }
  
  // ========== Authentication Helpers ==========
  
  static Future<void> saveAuthToken(String token) async {
    await saveString(StorageConstants.keyAuthToken, token);
  }
  
  static String? getAuthToken() {
    return getString(StorageConstants.keyAuthToken);
  }
  
  static Future<void> saveUserId(String userId) async {
    await saveString(StorageConstants.keyUserId, userId);
  }
  
  static String? getUserId() {
    return getString(StorageConstants.keyUserId);
  }
  
  static Future<void> saveUserRole(String role) async {
    await saveString(StorageConstants.keyUserRole, role);
  }
  
  static String? getUserRole() {
    return getString(StorageConstants.keyUserRole);
  }
  
  static Future<void> setLoggedIn(bool value) async {
    await saveBool(StorageConstants.keyIsLoggedIn, value);
  }
  
  static bool isLoggedIn() {
    return getBool(StorageConstants.keyIsLoggedIn) ?? false;
  }
  
  static Future<void> logout() async {
    await remove(StorageConstants.keyAuthToken);
    await remove(StorageConstants.keyUserId);
    await remove(StorageConstants.keyUserRole);
    await setLoggedIn(false);
  }
}
