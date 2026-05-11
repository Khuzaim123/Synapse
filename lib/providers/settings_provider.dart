import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:synapse/models/ai_settings_model.dart';

class SettingsProvider extends ChangeNotifier {
  final _secure = const FlutterSecureStorage();

  AISettings _ai = AISettings();
  AISettings get ai => _ai;

  String _openAiKey = '';
  String get openAiKey => _openAiKey;

  String _anthropicKey = '';
  String get anthropicKey => _anthropicKey;

  String _deepSeekKey = '';
  String get deepSeekKey => _deepSeekKey;

  String _grokKey = '';
  String get grokKey => _grokKey;

  String get activeKey {
    switch (_ai.provider) {
      case 'anthropic':
        return _anthropicKey;
      case 'deepseek':
        return _deepSeekKey;
      case 'grok':
        return _grokKey;
      default:
        return _openAiKey;
    }
  }

  // User prefs
  double _fontSize = 14;
  double get fontSize => _fontSize;

  int _chatBubbleStyle = 0; // 0 = rounded, 1 = sharp, 2 = minimal
  int get chatBubbleStyle => _chatBubbleStyle;

  bool _soundEnabled = false;
  bool get soundEnabled => _soundEnabled;

  bool _animationsEnabled = true;
  bool get animationsEnabled => _animationsEnabled;

  int _autoDeleteDays = 0; // 0 = never
  int get autoDeleteDays => _autoDeleteDays;

  Future<void> init() async {
    _openAiKey = await _secure.read(key: 'openai_key') ?? '';
    _anthropicKey = await _secure.read(key: 'anthropic_key') ?? '';
    _deepSeekKey = await _secure.read(key: 'deepseek_key') ?? '';
    _grokKey = await _secure.read(key: 'grok_key') ?? '';

    final prefs = await SharedPreferences.getInstance();
    _fontSize = prefs.getDouble('font_size') ?? 14;
    _chatBubbleStyle = prefs.getInt('bubble_style') ?? 0;
    _soundEnabled = prefs.getBool('sound') ?? false;
    _animationsEnabled = prefs.getBool('animations') ?? true;
    _autoDeleteDays = prefs.getInt('auto_delete') ?? 0;

    // Load AI settings from prefs (quick local cache)
    final provider = prefs.getString('ai_provider');
    if (provider != null) {
      _ai = AISettings(
        provider: provider,
        model: prefs.getString('ai_model') ?? _ai.model,
        temperature: prefs.getDouble('ai_temp') ?? _ai.temperature,
        maxTokens: prefs.getInt('ai_max_tokens') ?? _ai.maxTokens,
        topP: prefs.getDouble('ai_top_p') ?? _ai.topP,
        frequencyPenalty:
            prefs.getDouble('ai_freq_pen') ?? _ai.frequencyPenalty,
        presencePenalty: prefs.getDouble('ai_pres_pen') ?? _ai.presencePenalty,
        systemPrompt: prefs.getString('ai_sys_prompt') ?? _ai.systemPrompt,
        conversationMemory:
            prefs.getBool('ai_memory') ?? _ai.conversationMemory,
        responseLength: prefs.getString('ai_resp_len') ?? _ai.responseLength,
        tone: prefs.getString('ai_tone') ?? _ai.tone,
      );
    }
  }

  // ─── AI settings setters ───────────────────────────────────
  void updateAI(AISettings newSettings) {
    _ai = newSettings;
    _persistAI();
    notifyListeners();
  }

  void setProvider(String p) {
    _ai.provider = p;
    // Auto-select first model for the new provider
    List<String> models;
    switch (p) {
      case 'anthropic':
        models = [
          'claude-3-5-sonnet-20241022',
          'claude-3-5-haiku-20241022',
          'claude-3-opus-20240229',
          'claude-3-haiku-20240307',
        ];
        break;
      case 'deepseek':
        models = ['deepseek-chat', 'deepseek-coder'];
        break;
      case 'grok':
        models = ['grok-1', 'grok-2'];
        break;
      default:
        models = ['gpt-4o', 'gpt-4-turbo', 'gpt-4', 'gpt-3.5-turbo'];
    }
    if (!models.contains(_ai.model)) {
      _ai.model = models.first;
    }
    _persistAI();
    notifyListeners();
  }

  void setModel(String m) {
    _ai.model = m;
    _persistAI();
    notifyListeners();
  }

  void setTemperature(double v) {
    _ai.temperature = v;
    _persistAI();
    notifyListeners();
  }

  void setMaxTokens(int v) {
    _ai.maxTokens = v;
    _persistAI();
    notifyListeners();
  }

  void setTopP(double v) {
    _ai.topP = v;
    _persistAI();
    notifyListeners();
  }

  void setFrequencyPenalty(double v) {
    _ai.frequencyPenalty = v;
    _persistAI();
    notifyListeners();
  }

  void setPresencePenalty(double v) {
    _ai.presencePenalty = v;
    _persistAI();
    notifyListeners();
  }

  void setSystemPrompt(String s) {
    _ai.systemPrompt = s;
    _persistAI();
    notifyListeners();
  }

  void setConversationMemory(bool v) {
    _ai.conversationMemory = v;
    _persistAI();
    notifyListeners();
  }

  void setResponseLength(String v) {
    _ai.responseLength = v;
    _persistAI();
    notifyListeners();
  }

  void setTone(String v) {
    _ai.tone = v;
    _persistAI();
    notifyListeners();
  }

  // ─── API keys ──────────────────────────────────────────────
  Future<void> setOpenAiKey(String k) async {
    _openAiKey = k;
    await _secure.write(key: 'openai_key', value: k);
    notifyListeners();
  }

  Future<void> setAnthropicKey(String k) async {
    _anthropicKey = k;
    await _secure.write(key: 'anthropic_key', value: k);
    notifyListeners();
  }

  Future<void> setDeepSeekKey(String k) async {
    _deepSeekKey = k;
    await _secure.write(key: 'deepseek_key', value: k);
    notifyListeners();
  }

  Future<void> setGrokKey(String k) async {
    _grokKey = k;
    await _secure.write(key: 'grok_key', value: k);
    notifyListeners();
  }

  // ─── User prefs setters ───────────────────────────────────
  Future<void> setFontSize(double v) async {
    _fontSize = v;
    notifyListeners();
    (await SharedPreferences.getInstance()).setDouble('font_size', v);
  }

  Future<void> setChatBubbleStyle(int v) async {
    _chatBubbleStyle = v;
    notifyListeners();
    (await SharedPreferences.getInstance()).setInt('bubble_style', v);
  }

  Future<void> setSoundEnabled(bool v) async {
    _soundEnabled = v;
    notifyListeners();
    (await SharedPreferences.getInstance()).setBool('sound', v);
  }

  Future<void> setAnimationsEnabled(bool v) async {
    _animationsEnabled = v;
    notifyListeners();
    (await SharedPreferences.getInstance()).setBool('animations', v);
  }

  Future<void> setAutoDeleteDays(int v) async {
    _autoDeleteDays = v;
    notifyListeners();
    (await SharedPreferences.getInstance()).setInt('auto_delete', v);
  }

  // ─── Persist AI settings locally ──────────────────────────
  Future<void> _persistAI() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('ai_provider', _ai.provider);
    await p.setString('ai_model', _ai.model);
    await p.setDouble('ai_temp', _ai.temperature);
    await p.setInt('ai_max_tokens', _ai.maxTokens);
    await p.setDouble('ai_top_p', _ai.topP);
    await p.setDouble('ai_freq_pen', _ai.frequencyPenalty);
    await p.setDouble('ai_pres_pen', _ai.presencePenalty);
    await p.setString('ai_sys_prompt', _ai.systemPrompt);
    await p.setBool('ai_memory', _ai.conversationMemory);
    await p.setString('ai_resp_len', _ai.responseLength);
    await p.setString('ai_tone', _ai.tone);
  }
}
