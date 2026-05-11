class AISettings {
  String provider; // 'openai' | 'anthropic'
  String model;
  double temperature;
  int maxTokens;
  double topP;
  double frequencyPenalty;
  double presencePenalty;
  String systemPrompt;
  bool conversationMemory;
  String responseLength; // Short | Medium | Long
  String tone;

  AISettings({
    this.provider = 'openai',
    this.model = 'gpt-4o',
    this.temperature = 0.7,
    this.maxTokens = 1024,
    this.topP = 1.0,
    this.frequencyPenalty = 0.0,
    this.presencePenalty = 0.0,
    this.systemPrompt = 'You are Synapse, a helpful AI assistant.',
    this.conversationMemory = true,
    this.responseLength = 'Medium',
    this.tone = 'Professional',
  });

  Map<String, dynamic> toMap() => {
        'provider': provider,
        'model': model,
        'temperature': temperature,
        'maxTokens': maxTokens,
        'topP': topP,
        'frequencyPenalty': frequencyPenalty,
        'presencePenalty': presencePenalty,
        'systemPrompt': systemPrompt,
        'conversationMemory': conversationMemory,
        'responseLength': responseLength,
        'tone': tone,
      };

  factory AISettings.fromMap(Map<String, dynamic> m) => AISettings(
        provider: m['provider'] ?? 'openai',
        model: m['model'] ?? 'gpt-4o',
        temperature: (m['temperature'] ?? 0.7).toDouble(),
        maxTokens: m['maxTokens'] ?? 1024,
        topP: (m['topP'] ?? 1.0).toDouble(),
        frequencyPenalty: (m['frequencyPenalty'] ?? 0.0).toDouble(),
        presencePenalty: (m['presencePenalty'] ?? 0.0).toDouble(),
        systemPrompt: m['systemPrompt'] ?? 'You are Synapse, a helpful AI assistant.',
        conversationMemory: m['conversationMemory'] ?? true,
        responseLength: m['responseLength'] ?? 'Medium',
        tone: m['tone'] ?? 'Professional',
      );

  AISettings copyWith({
    String? provider,
    String? model,
    double? temperature,
    int? maxTokens,
    double? topP,
    double? frequencyPenalty,
    double? presencePenalty,
    String? systemPrompt,
    bool? conversationMemory,
    String? responseLength,
    String? tone,
  }) =>
      AISettings(
        provider: provider ?? this.provider,
        model: model ?? this.model,
        temperature: temperature ?? this.temperature,
        maxTokens: maxTokens ?? this.maxTokens,
        topP: topP ?? this.topP,
        frequencyPenalty: frequencyPenalty ?? this.frequencyPenalty,
        presencePenalty: presencePenalty ?? this.presencePenalty,
        systemPrompt: systemPrompt ?? this.systemPrompt,
        conversationMemory: conversationMemory ?? this.conversationMemory,
        responseLength: responseLength ?? this.responseLength,
        tone: tone ?? this.tone,
      );
}