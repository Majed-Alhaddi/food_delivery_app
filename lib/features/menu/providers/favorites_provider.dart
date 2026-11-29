// Locally saved favorite dishes, keyed by menu item name.
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesProvider extends ChangeNotifier {
  static const String _storageKey = 'favorites_v1';

  FavoritesProvider(this._prefs);

  final SharedPreferences _prefs;
  final Set<String> _names = <String>{};

  Future<void> load() async {
    final raw = _prefs.getString(_storageKey);
    if (raw == null) return;

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _names
        ..clear()
        ..addAll(decoded.map((value) => value.toString()));
      notifyListeners();
    } catch (_) {
      // Ignore malformed local favorites and start fresh.
    }
  }

  bool isFavorite(String name) => _names.contains(name);

  void toggle(String name) {
    if (_names.contains(name)) {
      _names.remove(name);
    } else {
      _names.add(name);
    }
    _persist();
    notifyListeners();
  }

  void _persist() {
    unawaited(_prefs.setString(_storageKey, jsonEncode(_names.toList())));
  }
}
