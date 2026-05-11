import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:synapse/models/ai_settings_model.dart';
import 'package:synapse/models/message_model.dart';

class FirestoreService {
  static final _db = FirebaseFirestore.instance;

  // ─── AI Settings ──────────────────────────────────────────
  static Future<void> saveSettings(String uid, AISettings s) =>
      _db.collection('users').doc(uid).set({'aiSettings': s.toMap()}, SetOptions(merge: true));

  static Future<AISettings?> loadSettings(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    final data = doc.data();
    if (data == null || data['aiSettings'] == null) return null;
    return AISettings.fromMap(Map<String, dynamic>.from(data['aiSettings']));
  }

  // ─── Messages ─────────────────────────────────────────────
  static Future<void> saveMessages(String uid, List<Message> msgs) =>
      _db.collection('users').doc(uid).set({
        'messages': msgs.map((m) => m.toMap()).toList(),
      }, SetOptions(merge: true));

  static Future<List<Message>> loadMessages(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) return [];
    final data = doc.data();
    if (data == null || data['messages'] == null) return [];
    return (data['messages'] as List).map((m) => Message.fromMap(Map<String, dynamic>.from(m))).toList();
  }

  // ─── Stats ────────────────────────────────────────────────
  static Future<void> incrementStats(String uid, {int messages = 0, int tokens = 0}) =>
      _db.collection('users').doc(uid).set({
        'stats': {
          'totalMessages': FieldValue.increment(messages),
          'totalTokens': FieldValue.increment(tokens),
        }
      }, SetOptions(merge: true));

  static Future<Map<String, int>> loadStats(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    final data = doc.data();
    if (data == null || data['stats'] == null) {
      return {'totalMessages': 0, 'totalTokens': 0};
    }
    final stats = Map<String, dynamic>.from(data['stats']);
    return {
      'totalMessages': (stats['totalMessages'] ?? 0) as int,
      'totalTokens': (stats['totalTokens'] ?? 0) as int,
    };
  }

  static Future<void> clearUserData(String uid) =>
      _db.collection('users').doc(uid).delete();
}