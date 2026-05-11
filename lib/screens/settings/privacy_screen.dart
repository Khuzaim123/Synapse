import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/chat_provider.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/utils/helpers.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  Future<void> _exportData(
    BuildContext context,
    ChatProvider chat,
    bool isJson,
  ) async {
    try {
      final text = isJson ? chat.exportAsJson() : chat.exportAsText();
      final dir = await getApplicationDocumentsDirectory();
      final file = File(
        '${dir.path}/synapse_export.${isJson ? 'json' : 'txt'}',
      );
      await file.writeAsString(text);

      if (context.mounted) {
        Helpers.showSnackBar(context, 'Exported successful. Sharing...');
        Share.shareXFiles([XFile(file.path)], text: 'Synapse Chat Export');
      }
    } catch (e) {
      if (context.mounted) {
        Helpers.showSnackBar(context, 'Export failed: $e', isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final chat =
        context.read<ChatProvider>(); // Don't watch if we just use for actions
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy & Data')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Data Retention',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: dark ? const Color(0xFF1F2937) : const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: dark ? Colors.white10 : Colors.grey.shade200,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Auto-delete Conversations',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Automatically clear your chat history after a specified number of days.',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonHideUnderline(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: dark ? const Color(0xFF374151) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: dark ? Colors.white10 : Colors.grey.shade300,
                        ),
                      ),
                      child: DropdownButton<int>(
                        value: settings.autoDeleteDays,
                        isExpanded: true,
                        icon: const Icon(Icons.keyboard_arrow_down),
                        items: const [
                          DropdownMenuItem(
                            value: 0,
                            child: Text('Never (Keep forever)'),
                          ),
                          DropdownMenuItem(
                            value: 1,
                            child: Text('After 1 day'),
                          ),
                          DropdownMenuItem(
                            value: 7,
                            child: Text('After 7 days'),
                          ),
                          DropdownMenuItem(
                            value: 30,
                            child: Text('After 30 days'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) settings.setAutoDeleteDays(v);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'Export Data',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _exportData(context, chat, false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          dark
                              ? const Color(0xFF1F2937)
                              : const Color(0xFFF9FAFB),
                      foregroundColor: dark ? Colors.white : Colors.black87,
                      elevation: 0,
                      side: BorderSide(
                        color: dark ? Colors.white10 : Colors.grey.shade200,
                      ),
                    ),
                    child: const Text('Export TXT'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _exportData(context, chat, true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          dark
                              ? const Color(0xFF1F2937)
                              : const Color(0xFFF9FAFB),
                      foregroundColor: dark ? Colors.white : Colors.black87,
                      elevation: 0,
                      side: BorderSide(
                        color: dark ? Colors.white10 : Colors.grey.shade200,
                      ),
                    ),
                    child: const Text('Export JSON'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'Danger Zone',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: SynapseColors.error,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: SynapseColors.error.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: SynapseColors.error.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Clear All Data',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: SynapseColors.error,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This will permanently delete all your conversational history, preferences, and local data. This action cannot be undone.',
                    style: TextStyle(
                      fontSize: 13,
                      color: SynapseColors.error.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder:
                              (ctx) => AlertDialog(
                                title: const Text('Clear All Data?'),
                                content: const Text(
                                  'This action is irreversible. All your messages and preferences will be deleted.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      chat.clearChat();
                                      Navigator.pop(ctx);
                                      Helpers.showSnackBar(
                                        context,
                                        'All data cleared',
                                      );
                                    },
                                    child: const Text(
                                      'Delete',
                                      style: TextStyle(
                                        color: SynapseColors.error,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SynapseColors.error,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Clear Data'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
