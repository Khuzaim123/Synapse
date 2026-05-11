import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/widgets/control_slider.dart';

class ModelSettingsScreen extends StatelessWidget {
  const ModelSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Model Settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Model',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: dark ? const Color(0xFF1F2937) : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: dark ? Colors.white10 : Colors.grey.shade200,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: settings.ai.model,
                  isExpanded: true,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: SynapseColors.primary,
                  ),
                  items:
                      _getModels(settings.ai.provider)
                          .map(
                            (m) => DropdownMenuItem(value: m, child: Text(m)),
                          )
                          .toList(),
                  onChanged: (v) {
                    if (v != null) settings.setModel(v);
                  },
                ),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Parameters',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ControlSlider(
              label: 'Temperature',
              description:
                  'Controls randomness: Lowering results in less random completions. As the temperature approaches zero, the model will become deterministic and repetitive.',
              value: settings.ai.temperature,
              min: 0.0,
              max: 2.0,
              divisions: 20,
              valueFormatter: (v) => v.toStringAsFixed(1),
              onChanged: settings.setTemperature,
            ),
            ControlSlider(
              label: 'Maximum Length',
              description:
                  'The maximum number of tokens to generate. Requests can use up to 4096 tokens shared between prompt and completion.',
              value: settings.ai.maxTokens.toDouble(),
              min: 50,
              max: 4096,
              divisions: 40,
              valueFormatter: (v) => v.toInt().toString(),
              onChanged: (v) => settings.setMaxTokens(v.toInt()),
            ),
            ControlSlider(
              label: 'Top P',
              description:
                  'Controls diversity via nucleus sampling: 0.5 means half of all likelihood-weighted options are considered.',
              value: settings.ai.topP,
              min: 0.0,
              max: 1.0,
              divisions: 20,
              valueFormatter: (v) => v.toStringAsFixed(2),
              onChanged: settings.setTopP,
            ),
            ControlSlider(
              label: 'Frequency Penalty',
              description:
                  'How much to penalize new tokens based on their existing frequency in the text so far. Decreases the models likelihood to repeat the same line verbatim.',
              value: settings.ai.frequencyPenalty,
              min: -2.0,
              max: 2.0,
              divisions: 40,
              valueFormatter: (v) => v.toStringAsFixed(2),
              onChanged: settings.setFrequencyPenalty,
            ),
            ControlSlider(
              label: 'Presence Penalty',
              description:
                  'How much to penalize new tokens based on whether they appear in the text so far. Increases the models likelihood to talk about new topics.',
              value: settings.ai.presencePenalty,
              min: -2.0,
              max: 2.0,
              divisions: 40,
              valueFormatter: (v) => v.toStringAsFixed(2),
              onChanged: settings.setPresencePenalty,
            ),
          ],
        ),
      ),
    );
  }

  List<String> _getModels(String provider) {
    switch (provider) {
      case 'anthropic':
        return [
          'claude-3-5-sonnet-20241022',
          'claude-3-5-haiku-20241022',
          'claude-3-opus-20240229',
          'claude-3-haiku-20240307',
        ];
      case 'deepseek':
        return ['deepseek-chat', 'deepseek-coder'];
      case 'grok':
        return ['grok-1', 'grok-2'];
      default:
        return ['gpt-4o', 'gpt-4-turbo', 'gpt-4', 'gpt-3.5-turbo'];
    }
  }
}
