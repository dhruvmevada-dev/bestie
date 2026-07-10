import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/models.dart';

class DataService {
  static FriendshipData? _cachedData;

  static Future<FriendshipData> loadData() async {
    if (_cachedData != null) return _cachedData!;
    final jsonStr = await rootBundle.loadString('assets/friendship_data.json');
    final json = jsonDecode(jsonStr) as Map<String, dynamic>;
    _cachedData = FriendshipData.fromJson(json);
    return _cachedData!;
  }
}
