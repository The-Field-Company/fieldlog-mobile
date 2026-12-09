import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/session.dart';
import 'auth_service.dart';

bool hasFormValue(dynamic v) {
  if (v == null) return false;
  if (v is String) return v.trim().isNotEmpty;
  if (v is Iterable) return v.isNotEmpty;
  if (v is Map) return v.values.any(hasFormValue);
  return true;
}

List<String> formFilePaths(Map<String, dynamic> data) {
  final paths = <String>[];
  void collect(dynamic v) {
    if (v is Map) {
      final path = v['file_path'];
      if (path is String && path.isNotEmpty) paths.add(path);
    } else if (v is Iterable) {
      v.forEach(collect);
    }
  }

  data.values.forEach(collect);
  return paths;
}

class FormDraft {
  final Session session;
  final Map<String, dynamic> data;
  final int page;
  final DateTime updatedAt;
  final String? owner;

  const FormDraft({
    required this.session,
    required this.data,
    required this.page,
    required this.updatedAt,
    this.owner,
  });

  int get filledCount => data.values.where(hasFormValue).length;

  Map<String, dynamic> toJson() => {
        'session': session.toJson(),
        'data': data,
        'page': page,
        'updated_at': updatedAt.toIso8601String(),
        'owner': owner,
      };

  factory FormDraft.fromJson(Map<String, dynamic> json) => FormDraft(
        session: Session.fromJson(json['session'] as Map<String, dynamic>),
        data: Map<String, dynamic>.from(json['data'] as Map),
        page: (json['page'] as num?)?.toInt() ?? 0,
        updatedAt:
            DateTime.tryParse(json['updated_at'] as String? ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        owner: json['owner'] as String?,
      );
}

class DraftService {
  static const _prefix = 'form_draft_';
  static final ValueNotifier<int> changes = ValueNotifier(0);

  static String? get _currentUser => AuthService.getUsername();

  static String _key(int sessionId) => '$_prefix$sessionId';

  static Future<void> save(
    Session session,
    Map<String, dynamic> data,
    int page,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    if (!data.values.any(hasFormValue)) {
      await prefs.remove(_key(session.id));
      changes.value++;
      return;
    }
    final draft = FormDraft(
      session: session,
      data: data,
      page: page,
      updatedAt: DateTime.now(),
      owner: _currentUser,
    );
    await prefs.setString(
      _key(session.id),
      jsonEncode(draft.toJson(), toEncodable: (o) => o.toString()),
    );
    changes.value++;
  }

  static Future<FormDraft?> load(int sessionId) async {
    final prefs = await SharedPreferences.getInstance();
    final draft = _decode(prefs.getString(_key(sessionId)));
    if (draft == null || draft.owner != _currentUser) return null;
    draft.data.removeWhere((_, v) => _hasMissingFile(v));
    return draft;
  }

  static Future<FormDraft?> latest() async {
    final drafts = (await _all()).where((d) => d.owner == _currentUser).toList();
    if (drafts.isEmpty) return null;
    drafts.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return drafts.first;
  }

  static Future<List<String>> filePaths() async {
    final drafts = await _all();
    return [for (final d in drafts) ...formFilePaths(d.data)];
  }

  static Future<void> clear(int sessionId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key(sessionId));
    changes.value++;
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    for (final path in await filePaths()) {
      try {
        final file = File(path);
        if (await file.exists()) await file.delete();
      } catch (_) {}
    }
    for (final key in prefs.getKeys().where((k) => k.startsWith(_prefix))) {
      await prefs.remove(key);
    }
    changes.value++;
  }

  static Future<List<FormDraft>> _all() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs
        .getKeys()
        .where((k) => k.startsWith(_prefix))
        .map((k) => _decode(prefs.getString(k)))
        .whereType<FormDraft>()
        .toList();
  }

  static FormDraft? _decode(String? raw) {
    if (raw == null) return null;
    try {
      return FormDraft.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  static bool _hasMissingFile(dynamic v) {
    if (v is Map) {
      final path = v['file_path'];
      return path is String && path.isNotEmpty && !File(path).existsSync();
    }
    if (v is Iterable) return v.any(_hasMissingFile);
    return false;
  }
}
