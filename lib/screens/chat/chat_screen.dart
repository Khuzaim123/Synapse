import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/chat_provider.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/message_bubble.dart';
import 'package:synapse/widgets/synapse_icon.dart';
import 'package:synapse/widgets/empty_state.dart';
import 'package:synapse/widgets/shimmer_loading.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    _controller.clear();
    context.read<ChatProvider>().sendMessage(text);

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 100,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatProvider>();
    final settings = context.watch<SettingsProvider>();
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Text('Synapse Chat'),
            Text(
              settings.ai.model,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: SynapseIcon(SynapseIcons.trash, size: 20),
            onPressed: () {
              chat.clearChat();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child:
                chat.messages.isEmpty
                    ? const EmptyState(
                      svgIcon: SynapseIcons.chat,
                      title: 'Start a Conversation',
                      subtitle: 'Type a message below to interact with the AI.',
                    )
                    : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      itemCount: chat.messages.length + (chat.isTyping ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == chat.messages.length && chat.isTyping) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: ShimmerLoading(
                                width: 100,
                                height: 40,
                                borderRadius: 20,
                              ),
                            ),
                          );
                        }

                        final msg = chat.messages[index];
                        return MessageBubble(
                          text: msg.content,
                          isUser: msg.isUser,
                          timestamp: msg.timestamp,
                          bubbleStyle: settings.chatBubbleStyle,
                          fontSize: settings.fontSize,
                        );
                      },
                    ),
          ),
          _buildInputArea(context, dark),
        ],
      ),
    );
  }

  Widget _buildInputArea(BuildContext context, bool dark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1F2937) : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color:
                      dark ? const Color(0xFF374151) : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        maxLines: 4,
                        minLines: 1,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _sendMessage(),
                        style: const TextStyle(fontSize: 15),
                        decoration: const InputDecoration(
                          hintText: 'Type a message...',
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                          filled: false,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: SynapseIcon(
                        SynapseIcons.aiBrain,
                        size: 20,
                        color: SynapseColors.primary,
                      ),
                      onPressed: () {}, // Maybe open quick prompts
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: _sendMessage,
              child: Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  gradient: SynapseColors.gradient,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SynapseIcon(
                    SynapseIcons.send,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
