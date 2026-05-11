import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:synapse/config/constants.dart';
import 'package:synapse/models/ai_settings_model.dart';

class AIService {
  /// Sends a conversation to the configured AI provider and returns the reply.
  static Future<String> sendMessage({
    required List<Map<String, String>> messages,
    required AISettings settings,
    required String apiKey,
  }) async {
    if (apiKey.isEmpty) {
      throw Exception(
        'API key is not configured. Go to Settings → API Configuration.',
      );
    }

    if (settings.provider == 'anthropic') {
      return _sendAnthropic(messages, settings, apiKey);
    }

    String baseUrl = AppConstants.openAiBaseUrl;
    if (settings.provider == 'deepseek') baseUrl = AppConstants.deepSeekBaseUrl;
    if (settings.provider == 'grok') baseUrl = AppConstants.grokBaseUrl;

    return _sendOpenAI(messages, settings, apiKey, baseUrl);
  }

  // ─── OpenAI ────────────────────────────────────────────────
  static Future<String> _sendOpenAI(
    List<Map<String, String>> messages,
    AISettings settings,
    String apiKey,
    String baseUrl,
  ) async {
    final body = {
      'model': settings.model,
      'messages': [
        {'role': 'system', 'content': _buildSystemPrompt(settings)},
        ...messages,
      ],
      'temperature': settings.temperature,
      'max_tokens': settings.maxTokens,
      'top_p': settings.topP,
      'frequency_penalty': settings.frequencyPenalty,
      'presence_penalty': settings.presencePenalty,
    };

    final response = await http.post(
      Uri.parse('$baseUrl/chat/completions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      final err = jsonDecode(response.body);
      throw Exception(
        err['error']?['message'] ?? 'OpenAI API error ${response.statusCode}',
      );
    }

    final data = jsonDecode(response.body);
    return data['choices'][0]['message']['content'] as String;
  }

  // ─── Anthropic ─────────────────────────────────────────────
  static Future<String> _sendAnthropic(
    List<Map<String, String>> messages,
    AISettings settings,
    String apiKey,
  ) async {
    final body = {
      'model': settings.model,
      'max_tokens': settings.maxTokens,
      'system': _buildSystemPrompt(settings),
      'messages':
          messages.map((m) {
            return {
              'role': m['role'] == 'assistant' ? 'assistant' : 'user',
              'content': m['content'],
            };
          }).toList(),
      'temperature': settings.temperature,
      'top_p': settings.topP,
    };

    final response = await http.post(
      Uri.parse('${AppConstants.anthropicBaseUrl}/messages'),
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': apiKey,
        'anthropic-version': '2023-06-01',
      },
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      final err = jsonDecode(response.body);
      throw Exception(
        err['error']?['message'] ??
            'Anthropic API error ${response.statusCode}',
      );
    }

    final data = jsonDecode(response.body);
    final content = data['content'] as List;
    return content.first['text'] as String;
  }

  /// Combine system prompt + tone + response-length directives.
  static String _buildSystemPrompt(AISettings s) {
    final buf = StringBuffer(s.systemPrompt);
    buf.write('\n\nTone: ${s.tone}.');
    switch (s.responseLength) {
      case 'Short':
        buf.write(' Keep responses concise (1–3 sentences).');
        break;
      case 'Long':
        buf.write(' Provide detailed, thorough responses.');
        break;
      default:
        buf.write(' Use a moderate response length.');
    }
    return buf.toString();
  }

  /// Quick connectivity test.
  static Future<bool> testConnection(String provider, String apiKey) async {
    try {
      if (provider == 'anthropic') {
        final res = await http.post(
          Uri.parse('${AppConstants.anthropicBaseUrl}/messages'),
          headers: {
            'Content-Type': 'application/json',
            'x-api-key': apiKey,
            'anthropic-version': '2023-06-01',
          },
          body: jsonEncode({
            'model': 'claude-3-haiku-20240307',
            'max_tokens': 10,
            'messages': [
              {'role': 'user', 'content': 'Hi'},
            ],
          }),
        );
        return res.statusCode == 200;
      } else {
        String baseUrl = AppConstants.openAiBaseUrl;
        String model = 'gpt-3.5-turbo';
        if (provider == 'deepseek') {
          baseUrl = AppConstants.deepSeekBaseUrl;
          model = 'deepseek-chat';
        } else if (provider == 'grok') {
          baseUrl = AppConstants.grokBaseUrl;
          model = 'grok-1';
        }

        final res = await http.post(
          Uri.parse('$baseUrl/chat/completions'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $apiKey',
          },
          body: jsonEncode({
            'model': model,
            'messages': [
              {'role': 'user', 'content': 'Hi'},
            ],
            'max_tokens': 5,
          }),
        );
        return res.statusCode == 200;
      }
    } catch (_) {
      return false;
    }
  }
}
