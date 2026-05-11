import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/constants.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/animated_toggle.dart';
import 'package:synapse/widgets/custom_text_field.dart';
import 'package:synapse/widgets/section_header.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class BehaviorSettingsScreen extends StatefulWidget {
  const BehaviorSettingsScreen({super.key});

  @override
  State<BehaviorSettingsScreen> createState() => _BehaviorSettingsScreenState();
}

class _BehaviorSettingsScreenState extends State<BehaviorSettingsScreen> {
  late final TextEditingController _promptCtrl;

  @override
  void initState() {
    super.initState();
    _promptCtrl = TextEditingController(
      text: context.read<SettingsProvider>().ai.systemPrompt,
    );
  }

  @override
  void dispose() {
    // Save prompt on exit
    context.read<SettingsProvider>().setSystemPrompt(_promptCtrl.text.trim());
    _promptCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final s = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: SynapseIcon(
            SynapseIcons.arrowBack,
            size: 22,
            color: dark ? Colors.white : Colors.black87,
          ),
        ),
        title: const Text('Behavior Settings'),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── System Prompt ──
            const SectionHeader(title: 'System Prompt'),
            CustomTextField(
              controller: _promptCtrl,
              hint: 'Enter system instructions for the AI...',
              maxLines: 5,
              svgIcon: SynapseIcons.edit,
            ),
            const SizedBox(height: 6),
            Text(
              'This message defines the AI\'s personality and behavior.',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
            ),
            const SizedBox(height: 28),

            // ── Conversation Memory ──
            const SectionHeader(title: 'Conversation Memory'),
            _buildToggleTile(
              title: 'Remember Previous Messages',
              subtitle: 'AI considers full conversation context',
              icon: SynapseIcons.memory,
              value: s.ai.conversationMemory,
              onChanged: s.setConversationMemory,
              dark: dark,
            ),
            const SizedBox(height: 28),

            // ── Response Length ──
            const SectionHeader(title: 'Response Length'),
            Row(
              children: AppConstants.responseLengths
                  .map(
                    (len) => Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: len != AppConstants.responseLengths.last
                              ? 10
                              : 0,
                        ),
                        child: _OptionChip(
                          label: len,
                          selected: s.ai.responseLength == len,
                          onTap: () => s.setResponseLength(len),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 28),

            // ── Tone ──
            const SectionHeader(title: 'Conversation Tone'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: AppConstants.toneOptions
                  .map(
                    (tone) => _OptionChip(
                      label: tone,
                      selected: s.ai.tone == tone,
                      onTap: () => s.setTone(tone),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTile({
    required String title,
    required String subtitle,
    required String icon,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool dark,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1F2937) : const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: dark ? Colors.white10 : Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          SynapseIcon(icon, size: 22, color: SynapseColors.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 3),
                Text(subtitle,
                    style:
                        TextStyle(fontSize: 12, color: Colors.grey.shade500)),
              ],
            ),
          ),
          AnimatedToggle(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _OptionChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _OptionChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        decoration: BoxDecoration(
          gradient: selected ? SynapseColors.gradientSubtle : null,
          color: selected
              ? null
              : (Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xFF1F2937)
                  : const Color(0xFFF3F4F6)),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? Colors.transparent
                : (Theme.of(context).brightness == Brightness.dark
                    ? Colors.white10
                    : Colors.grey.shade300),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : null,
          ),
        ),
      ),
    );
  }
}