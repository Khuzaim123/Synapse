import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final int bubbleStyle;
  final double fontSize;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.bubbleStyle = 0,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = bubbleStyle == 1 ? 4.0 : (bubbleStyle == 2 ? 16.0 : 20.0);

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: isUser ? SynapseColors.gradientSubtle : null,
          color: isUser
              ? null
              : (dark ? const Color(0xFF1F2937) : const Color(0xFFF3F4F6)),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(radius),
            topRight: Radius.circular(radius),
            bottomLeft: Radius.circular(isUser ? radius : 4),
            bottomRight: Radius.circular(isUser ? 4 : radius),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectableText(
              text,
              style: TextStyle(
                color: isUser
                    ? Colors.white
                    : (dark ? Colors.white : Colors.black87),
                fontSize: fontSize,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Helpers.formatTimestamp(timestamp),
                  style: TextStyle(
                    color: isUser
                        ? Colors.white.withOpacity(0.65)
                        : Colors.grey.shade500,
                    fontSize: 11,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: text));
                    Helpers.showSnackBar(context, 'Copied to clipboard');
                  },
                  child: SynapseIcon(
                    SynapseIcons.copy,
                    size: 14,
                    color: isUser
                        ? Colors.white.withOpacity(0.5)
                        : Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}