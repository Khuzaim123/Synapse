class AppConstants {
  static const appName = 'Synapse';
  static const appVersion = '1.0.0';
  static const appTagline = 'Your AI Control Center';

  static const openAiBaseUrl = 'https://api.openai.com/v1';
  static const anthropicBaseUrl = 'https://api.anthropic.com/v1';
  static const deepSeekBaseUrl = 'https://api.deepseek.com';
  static const grokBaseUrl = 'https://api.x.ai/v1';

  static const availableModels = {
    'openai': ['gpt-4o', 'gpt-4-turbo', 'gpt-4', 'gpt-3.5-turbo'],
    'anthropic': [
      'claude-3-5-sonnet-20241022',
      'claude-3-5-haiku-20241022',
      'claude-3-opus-20240229',
      'claude-3-haiku-20240307',
    ],
    'deepseek': ['deepseek-chat', 'deepseek-coder'],
    'grok': ['grok-1', 'grok-2'],
  };

  static const toneOptions = [
    'Professional',
    'Casual',
    'Creative',
    'Technical',
    'Friendly',
    'Academic',
  ];

  static const responseLengths = ['Short', 'Medium', 'Long'];
}
