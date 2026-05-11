import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/auth_provider.dart';
import 'package:synapse/providers/chat_provider.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/glass_card.dart';
import 'package:synapse/widgets/section_header.dart';
import 'package:synapse/widgets/stat_card.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class HomeScreen extends StatelessWidget {
  final void Function(int)? onTabSwitch;
  const HomeScreen({super.key, this.onTabSwitch});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final auth = context.watch<AuthProvider>();
    final chat = context.watch<ChatProvider>();
    final settings = context.watch<SettingsProvider>();

    final greeting = _greeting(auth);

    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            _FadeSlideIn(
              delay: 0,
              child: _buildHeader(context, greeting, dark),
            ),
            const SizedBox(height: 24),

            // ── Stats ──
            _FadeSlideIn(
              delay: 1,
              child: Row(
                children: [
                  StatCard(
                    svgIcon: SynapseIcons.chat,
                    value: '${chat.messageCount}',
                    label: 'Messages',
                    gradientColors: const [
                      SynapseColors.primary,
                      SynapseColors.secondary,
                    ],
                  ),
                  const SizedBox(width: 16),
                  StatCard(
                    svgIcon: SynapseIcons.tokens,
                    value: '${chat.totalTokensUsed}',
                    label: 'Tokens Used',
                    gradientColors: const [
                      SynapseColors.accent,
                      Color(0xFFF472B6),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ── Active Model Card ──
            _FadeSlideIn(
              delay: 2,
              child: _buildActiveModel(context, settings, dark),
            ),
            const SizedBox(height: 28),

            // ── Quick Actions ──
            _FadeSlideIn(
              delay: 3,
              child: Column(
                children: [
                  const SectionHeader(title: 'Quick Actions'),
                  Row(
                    children: [
                      _QuickAction(
                        icon: SynapseIcons.plus,
                        label: 'New Chat',
                        colors: const [
                          SynapseColors.primary,
                          SynapseColors.secondary,
                        ],
                        onTap: () {
                          chat.clearChat();
                          onTabSwitch?.call(1);
                        },
                      ),
                      const SizedBox(width: 12),
                      _QuickAction(
                        icon: SynapseIcons.slider,
                        label: 'AI Settings',
                        colors: const [
                          SynapseColors.secondary,
                          SynapseColors.accent,
                        ],
                        onTap: () => onTabSwitch?.call(2),
                      ),
                      const SizedBox(width: 12),
                      _QuickAction(
                        icon: SynapseIcons.key,
                        label: 'API Keys',
                        colors: const [
                          SynapseColors.accent,
                          Color(0xFFF472B6),
                        ],
                        onTap: () => onTabSwitch?.call(2),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ── Recent Activity ──
            _FadeSlideIn(
              delay: 4,
              child: Column(
                children: [
                  SectionHeader(
                    title: 'Recent Activity',
                    trailing: chat.messages.isNotEmpty
                        ? GestureDetector(
                            onTap: () => onTabSwitch?.call(1),
                            child: Text(
                              'View All',
                              style: TextStyle(
                                color: SynapseColors.primary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        : null,
                  ),
                  if (chat.messages.isEmpty)
                    GlassCard(
                      child: Row(
                        children: [
                          SynapseIcon(
                            SynapseIcons.emptyChat,
                            size: 48,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'No conversations yet',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Start a chat with your AI assistant',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...chat.messages.reversed
                        .take(5)
                        .map((m) => _RecentMessageTile(
                              content: Helpers.truncate(m.content, 60),
                              isUser: m.isUser,
                              time: Helpers.formatTimestamp(m.timestamp),
                            )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _greeting(AuthProvider auth) {
    final hour = DateTime.now().hour;
    final prefix =
        hour < 12 ? 'Good Morning' : (hour < 17 ? 'Good Afternoon' : 'Good Evening');

    if (auth.user?.displayName != null && auth.user!.displayName!.isNotEmpty) {
      return '$prefix, ${auth.user!.displayName!.split(' ').first}';
    }
    if (auth.user?.email != null) {
      return '$prefix, ${auth.user!.email!.split('@').first}';
    }
    return '$prefix, Explorer';
  }

  Widget _buildHeader(BuildContext context, String greeting, bool dark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: SynapseColors.gradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: SynapseColors.primary.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.string(
                SynapseIcons.synapseLogo,
                width: 36,
                height: 36,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Synapse',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            greeting,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Your AI assistant is ready',
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveModel(
      BuildContext context, SettingsProvider settings, bool dark) {
    final hasKey = settings.activeKey.isNotEmpty;
    return GlassCard(
      onTap: () => onTabSwitch?.call(2),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: SynapseColors.gradientSubtle,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: SynapseIcon(SynapseIcons.modelCube,
                  size: 24, color: Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  settings.ai.model,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${settings.ai.provider.toUpperCase()} • Temp ${settings.ai.temperature.toStringAsFixed(1)}',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: hasKey
                  ? SynapseColors.success.withOpacity(0.15)
                  : SynapseColors.warning.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              hasKey ? 'Connected' : 'No Key',
              style: TextStyle(
                color: hasKey ? SynapseColors.success : SynapseColors.warning,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Quick Action Button ────────────────────────────────────
class _QuickAction extends StatelessWidget {
  final String icon;
  final String label;
  final List<Color> colors;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: dark ? const Color(0xFF1F2937) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: dark ? Colors.white10 : Colors.grey.shade200,
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: colors),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: SynapseIcon(icon, size: 20, color: Colors.white),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Recent Message Tile ────────────────────────────────────
class _RecentMessageTile extends StatelessWidget {
  final String content;
  final bool isUser;
  final String time;

  const _RecentMessageTile({
    required this.content,
    required this.isUser,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: dark ? Colors.white10 : Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isUser
                  ? SynapseColors.primary.withOpacity(0.15)
                  : SynapseColors.accent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: SynapseIcon(
                isUser ? SynapseIcons.profile : SynapseIcons.aiBrain,
                size: 18,
                color: isUser ? SynapseColors.primary : SynapseColors.accent,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isUser ? 'You' : 'Synapse AI',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  content,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}

// ─── Staggered entrance animation ───────────────────────────
class _FadeSlideIn extends StatelessWidget {
  final int delay;
  final Widget child;
  const _FadeSlideIn({required this.delay, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + (delay * 120)),
      curve: Curves.easeOutCubic,
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}