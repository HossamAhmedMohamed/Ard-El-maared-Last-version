// إنشاء ملف جديد: location_cache.dart
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocationCache {
  static const String _locationKey = 'cached_location';
  static const String _timestampKey = 'location_timestamp';
  static const String _addressKey = 'cached_address';
  static const int _cacheValidityMinutes = 15; // 15 دقيقة

  // حفظ الموقع في الكاش
  static Future<void> saveLocation({
    required double latitude,
    required double longitude,
    required String address,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      final locationData = {
        'latitude': latitude,
        'longitude': longitude,
      };
      
      await prefs.setString(_locationKey, jsonEncode(locationData));
      await prefs.setString(_addressKey, address);
      await prefs.setInt(_timestampKey, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving location to cache: $e');
      }
    }
  }

  // جلب الموقع من الكاش
  static Future<Map<String, dynamic>?> getCachedLocation() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      final locationString = prefs.getString(_locationKey);
      final address = prefs.getString(_addressKey);
      final timestamp = prefs.getInt(_timestampKey);
      
      if (locationString == null || address == null || timestamp == null) {
        return null;
      }
      
      // التحقق من صحة التوقيت
      final now = DateTime.now().millisecondsSinceEpoch;
      final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final difference = now - timestamp;
      final validityDuration = const Duration(minutes: _cacheValidityMinutes);
      
      if (difference > validityDuration.inMilliseconds) {
        // انتهت صلاحية الكاش
        await clearCache();
        return null;
      }
      
      final locationData = jsonDecode(locationString) as Map<String, dynamic>;
      
      return {
        'latitude': locationData['latitude'],
        'longitude': locationData['longitude'],
        'address': address,
        'cachedAt': cacheTime,
      };
    } catch (e) {
      if (kDebugMode) {
        print('Error getting cached location: $e');
      }
      return null;
    }
  }

  // مسح الكاش
  static Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_locationKey);
      await prefs.remove(_addressKey);
      await prefs.remove(_timestampKey);
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing location cache: $e');
      }
    }
  }

  // التحقق من صحة الكاش
  static Future<bool> isCacheValid() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final timestamp = prefs.getInt(_timestampKey);
      
      if (timestamp == null) return false;
      
      final now = DateTime.now().millisecondsSinceEpoch;
      final difference = now - timestamp;
      final validityDuration = const Duration(minutes: _cacheValidityMinutes);
      
      return difference <= validityDuration.inMilliseconds;
    } catch (e) {
      if (kDebugMode) {
        print('Error checking cache validity: $e');
      }
      return false;
    }
  }
}