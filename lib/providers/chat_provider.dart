import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:synapse/models/message_model.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/services/ai_service.dart';

class ChatProvider extends ChangeNotifier {
  final SettingsProvider _settings;
  ChatProvider(this._settings);

  final _uuid = const Uuid();
  final List<Message> _messages = [];
  List<Message> get messages => List.unmodifiable(_messages);

  bool _isTyping = false;
  bool get isTyping => _isTyping;

  int _totalTokensUsed = 0;
  int get totalTokensUsed => _totalTokensUsed;

  int get messageCount => _messages.length;

  Future<void> sendMessage(String text) async {
    // Add user message
    final userMsg = Message(
      id: _uuid.v4(),
      content: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    _messages.add(userMsg);
    _isTyping = true;
    notifyListeners();

    try {
      // Build conversation history for API
      List<Map<String, String>> history;
      if (_settings.ai.conversationMemory) {
        history = _messages
            .map((m) => {
                  'role': m.isUser ? 'user' : 'assistant',
                  'content': m.content,
                })
            .toList();
      } else {
        history = [
          {'role': 'user', 'content': text}
        ];
      }

      final reply = await AIService.sendMessage(
        messages: history,
        settings: _settings.ai,
        apiKey: _settings.activeKey,
      );

      final aiMsg = Message(
        id: _uuid.v4(),
        content: reply,
        isUser: false,
        timestamp: DateTime.now(),
        tokenCount: reply.split(' ').length * 2, // rough estimate
      );
      _messages.add(aiMsg);
      _totalTokensUsed += aiMsg.tokenCount ?? 0;
    } catch (e) {
      final errMsg = Message(
        id: _uuid.v4(),
        content: 'Error: ${e.toString().replaceFirst('Exception: ', '')}',
        isUser: false,
        timestamp: DateTime.now(),
      );
      _messages.add(errMsg);
    }

    _isTyping = false;
    notifyListeners();
  }

  void clearChat() {
    _messages.clear();
    notifyListeners();
  }

  void deleteMessage(String id) {
    _messages.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  String exportAsText() {
    final buf = StringBuffer('Synapse Chat Export\n');
    buf.writeln('${'=' * 40}\n');
    for (final m in _messages) {
      buf.writeln('${m.isUser ? "You" : "AI"} (${m.timestamp.toIso8601String()}):');
      buf.writeln(m.content);
      buf.writeln();
    }
    return buf.toString();
  }

  String exportAsJson() {
    final list = _messages.map((m) => m.toMap()).toList();
    // Simple JSON array string
    final buf = StringBuffer('[\n');
    for (var i = 0; i < list.length; i++) {
      buf.write('  ${list[i]}');
      if (i < list.length - 1) buf.write(',');
      buf.writeln();
    }
    buf.write(']');
    return buf.toString();
  }
}