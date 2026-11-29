// First-launch intro state backed by one local preference.
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingProvider extends ChangeNotifier {
  static const String _storageKey = 'intro_seen';

  OnboardingProvider(this._prefs) {
    _seen = _prefs.getBool(_storageKey) ?? false;
  }

  final SharedPreferences _prefs;
  bool _seen = false;

  bool get shouldShow => !_seen;

  Future<void> complete() async {
    if (_seen) return;
    _seen = true;
    await _prefs.setBool(_storageKey, true);
    notifyListeners();
  }

  Future<void> showAgain() async {
    if (!_seen) return;
    _seen = false;
    await _prefs.setBool(_storageKey, false);
    notifyListeners();
  }
}
