import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class NoticeLocalDataSource {
  const NoticeLocalDataSource(this._preferences);

  static const _readStatesKey = 'notices.read_states';

  final SharedPreferences _preferences;

  Map<String, bool> readStates() {
    final raw = _preferences.getString(_readStatesKey);
    if (raw == null) return {};

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((id, isRead) => MapEntry(id, isRead == true));
  }

  Future<void> saveReadStates(Map<String, bool> updates) {
    return _preferences.setString(
      _readStatesKey,
      jsonEncode({...readStates(), ...updates}),
    );
  }
}
