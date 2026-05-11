import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/screens/settings/api_config_screen.dart';
import 'package:synapse/screens/settings/behavior_settings_screen.dart';
import 'package:synapse/screens/settings/model_settings_screen.dart';
import 'package:synapse/screens/settings/privacy_screen.dart';
import 'package:synapse/screens/settings/user_preferences_screen.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Control Panel',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Customize your AI experience',
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                ],
              ),
            ),

            // ── Current Config Summary ──
            _buildSummaryCard(context, settings),
            const SizedBox(height: 24),

            // ── Settings Tiles ──
            _SettingsTile(
              icon: SynapseIcons.modelCube,
              title: 'Model Settings',
              subtitle:
                  '${settings.ai.model} • Temp ${settings.ai.temperature.toStringAsFixed(1)}',
              colors: const [SynapseColors.primary, SynapseColors.secondary],
              onTap: () => _push(context, const ModelSettingsScreen()),
            ),
            _SettingsTile(
              icon: SynapseIcons.aiBrain,
              title: 'Behavior Settings',
              subtitle:
                  '${settings.ai.tone} • ${settings.ai.responseLength} responses',
              colors: const [SynapseColors.secondary, SynapseColors.accent],
              onTap: () => _push(context, const BehaviorSettingsScreen()),
            ),
            _SettingsTile(
              icon: SynapseIcons.key,
              title: 'API Configuration',
              subtitle:
                  settings.activeKey.isNotEmpty
                      ? 'Key configured ✓'
                      : 'No API key set',
              colors: const [SynapseColors.accent, Color(0xFFF472B6)],
              onTap: () => _push(context, const ApiConfigScreen()),
            ),
            _SettingsTile(
              icon: SynapseIcons.palette,
              title: 'User Preferences',
              subtitle: 'Theme, fonts, sounds & animations',
              colors: const [Color(0xFF10B981), Color(0xFF06B6D4)],
              onTap: () => _push(context, const UserPreferencesScreen()),
            ),
            _SettingsTile(
              icon: SynapseIcons.shield,
              title: 'Privacy & Data',
              subtitle: 'Export data, clear history',
              colors: const [Color(0xFFF59E0B), Color(0xFFEF4444)],
              onTap: () => _push(context, const PrivacyScreen()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, SettingsProvider s) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: SynapseColors.gradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: SynapseColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Active Configuration',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            s.ai.model,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Chip(label: s.ai.provider.toUpperCase()),
              _Chip(label: 'Temp ${s.ai.temperature.toStringAsFixed(1)}'),
              _Chip(label: '${s.ai.maxTokens} tokens'),
              _Chip(label: s.ai.tone),
            ],
          ),
        ],
      ),
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => screen,
        transitionsBuilder:
            (_, a, __, child) => SlideTransition(
              position: Tween(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
              child: child,
            ),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }
}

// ─── Chip inside summary card ───────────────────────────────
class _Chip extends StatelessWidget {
  final String label;
  const _Chip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ─── Settings Tile ──────────────────────────────────────────
class _SettingsTile extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final List<Color> colors;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: dark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: colors),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Center(
                    child: SynapseIcon(icon, size: 22, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
                SynapseIcon(
                  SynapseIcons.chevronRight,
                  size: 18,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
