import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/workspace_design.dart';

final sharedPreferencesProvider = Provider<SharedPreferencesService>((ref) {
  throw UnimplementedError(); // Will be overridden in main
});

class SharedPreferencesService {
  final SharedPreferences _prefs;

  SharedPreferencesService(this._prefs);

  static const String _keyHistory = 'office_history';
  static const String _keyLastProject = 'office_last_project';
  static const String _keyAppearanceMode = 'appearance_mode';
  static const String _keyAnimationMode = 'animation_mode';

  // --- History ---
  List<WorkspaceDesign> getHistory() {
    final String? jsonString = _prefs.getString(_keyHistory);
    if (jsonString == null) return [];
    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((e) => WorkspaceDesign.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveToHistory(WorkspaceDesign design) async {
    final history = getHistory();
    history.insert(0, design);
    final String jsonString = jsonEncode(
      history.map((e) => e.toJson()).toList(),
    );
    await _prefs.setString(_keyHistory, jsonString);
  }

  Future<void> clearHistory() async {
    await _prefs.remove(_keyHistory);
  }

  Future<void> deleteFromHistory(String id) async {
    final history = getHistory();
    history.removeWhere((element) => element.id == id);
    final String jsonString = jsonEncode(
      history.map((e) => e.toJson()).toList(),
    );
    await _prefs.setString(_keyHistory, jsonString);
  }

  // --- Last Project ---
  WorkspaceDesign? getLastProject() {
    final String? jsonString = _prefs.getString(_keyLastProject);
    if (jsonString == null) return null;
    try {
      return WorkspaceDesign.fromJson(jsonDecode(jsonString));
    } catch (e) {
      return null;
    }
  }

  Future<void> saveLastProject(WorkspaceDesign design) async {
    await _prefs.setString(_keyLastProject, jsonEncode(design.toJson()));
  }

  Future<void> clearLastProject() async {
    await _prefs.remove(_keyLastProject);
  }

  // --- Settings ---
  String getAppearanceMode() {
    return _prefs.getString(_keyAppearanceMode) ?? 'Soft Neutral Workspace';
  }

  Future<void> setAppearanceMode(String mode) async {
    await _prefs.setString(_keyAppearanceMode, mode);
  }

  String getAnimationMode() {
    return _prefs.getString(_keyAnimationMode) ?? 'Balanced';
  }

  Future<void> setAnimationMode(String mode) async {
    await _prefs.setString(_keyAnimationMode, mode);
  }

  Future<void> resetAllData() async {
    await _prefs.clear();
  }
}
