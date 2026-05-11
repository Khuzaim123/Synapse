import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & FAQ')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildItem(
            'How do I set up my API key?',
            'Go to Settings > API Configuration and paste your OpenAI or Anthropic API key in the respective fields.',
          ),
          _buildItem(
            'Why does the chat seem repetitive?',
            'Check your Model Settings. If the Temperature is too low or Frequency Penalty is high, it can impact behavior.',
          ),
          _buildItem(
            'Where is my chat history saved?',
            'Your chat history is saved securely and locally on the device unless you clear it from Privacy & Data.',
          ),
          _buildItem(
            'How do I switch to Dark Mode?',
            'Go to Settings > User Preferences and toggle the Dark Mode switch under Appearance.',
          ),
        ],
      ),
    );
  }

  Widget _buildItem(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
