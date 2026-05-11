import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/services/ai_service.dart';
import 'package:synapse/utils/helpers.dart';
import 'package:synapse/utils/svg_icons.dart';
import 'package:synapse/widgets/gradient_button.dart';
import 'package:synapse/widgets/synapse_icon.dart';

class ApiConfigScreen extends StatefulWidget {
  const ApiConfigScreen({super.key});

  @override
  State<ApiConfigScreen> createState() => _ApiConfigScreenState();
}

class _ApiConfigScreenState extends State<ApiConfigScreen> {
  final _keyCtrl = TextEditingController();
  bool _obscureKey = true;
  bool _testing = false;

  String _selectedProviderForInput = 'openai';

  final Map<String, String> _providerNames = {
    'openai': 'OpenAI',
    'anthropic': 'Anthropic Claude',
    'deepseek': 'DeepSeek',
    'grok': 'Grok (xAI)',
  };

  @override
  void dispose() {
    _keyCtrl.dispose();
    super.dispose();
  }

  String _getKeyForProvider(SettingsProvider s, String provider) {
    switch (provider) {
      case 'anthropic':
        return s.anthropicKey;
      case 'deepseek':
        return s.deepSeekKey;
      case 'grok':
        return s.grokKey;
      default:
        return s.openAiKey;
    }
  }

  Future<void> _setKeyForProvider(
    SettingsProvider s,
    String provider,
    String key,
  ) async {
    switch (provider) {
      case 'anthropic':
        await s.setAnthropicKey(key);
        break;
      case 'deepseek':
        await s.setDeepSeekKey(key);
        break;
      case 'grok':
        await s.setGrokKey(key);
        break;
      default:
        await s.setOpenAiKey(key);
        break;
    }
  }

  Future<void> _saveKey() async {
    final s = context.read<SettingsProvider>();
    await _setKeyForProvider(
      s,
      _selectedProviderForInput,
      _keyCtrl.text.trim(),
    );
    if (mounted) {
      Helpers.showSnackBar(
        context,
        '${_providerNames[_selectedProviderForInput]} API key saved!',
      );
      _keyCtrl.clear();
      FocusScope.of(context).unfocus();
    }
  }

  Future<void> _testConnection(String provider, String key) async {
    setState(() => _testing = true);
    final ok = await AIService.testConnection(provider, key);
    setState(() => _testing = false);

    if (mounted) {
      Helpers.showSnackBar(
        context,
        ok ? 'Connection successful!' : 'Connection failed. Check your key.',
        isError: !ok,
      );
    }
  }

  Future<void> _removeKey(String provider) async {
    final s = context.read<SettingsProvider>();
    await _setKeyForProvider(s, provider, '');
    if (mounted) {
      Helpers.showSnackBar(
        context,
        '${_providerNames[provider]} API key removed.',
      );
    }
  }

  void _setActiveProvider(String provider) {
    final s = context.read<SettingsProvider>();
    if (_getKeyForProvider(s, provider).isEmpty) {
      Helpers.showSnackBar(
        context,
        'Please configure API key for ${_providerNames[provider]} first.',
        isError: true,
      );
      return;
    }
    s.setProvider(provider);
    Helpers.showSnackBar(context, 'Switched to ${_providerNames[provider]}');
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final s = context.watch<SettingsProvider>();

    final configuredProviders =
        _providerNames.keys
            .where((p) => _getKeyForProvider(s, p).isNotEmpty)
            .toList();

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: dark ? Colors.white : Colors.black87),
        title: const Text('API Configuration'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Add New Key Section
            const Text(
              'Add New Configuration',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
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
                    'Select AI Provider',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: dark ? const Color(0xFF374151) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: dark ? Colors.white10 : Colors.grey.shade300,
                      ),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedProviderForInput,
                        isExpanded: true,
                        items:
                            _providerNames.entries
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e.key,
                                    child: Text(e.value),
                                  ),
                                )
                                .toList(),
                        onChanged: (v) {
                          if (v != null)
                            setState(() => _selectedProviderForInput = v);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _keyCtrl,
                    obscureText: _obscureKey,
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'monospace',
                    ),
                    decoration: InputDecoration(
                      hintText:
                          'Enter ${_providerNames[_selectedProviderForInput]!} API Key',
                      suffixIcon: GestureDetector(
                        onTap: () => setState(() => _obscureKey = !_obscureKey),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: SynapseIcon(
                            _obscureKey
                                ? SynapseIcons.eyeOff
                                : SynapseIcons.eye,
                            size: 20,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: GradientButton(
                          text: 'Save API Key',
                          onPressed: _saveKey,
                          height: 48,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed:
                              _testing
                                  ? null
                                  : () => _testConnection(
                                    _selectedProviderForInput,
                                    _keyCtrl.text.trim(),
                                  ),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 48),
                            side: const BorderSide(
                              color: SynapseColors.primary,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child:
                              _testing
                                  ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                  : const Text(
                                    'Test Connection',
                                    style: TextStyle(
                                      color: SynapseColors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            const Text(
              'Configured Providers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),

            if (configuredProviders.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Center(
                  child: Text(
                    'No providers configured yet.',
                    style: TextStyle(color: Colors.grey.shade500),
                  ),
                ),
              ),

            ...configuredProviders.map((p) => _buildProviderCard(p, s, dark)),
          ],
        ),
      ),
    );
  }

  Widget _buildProviderCard(String provider, SettingsProvider s, bool dark) {
    final isActive = s.ai.provider == provider;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1F2937) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color:
              isActive
                  ? SynapseColors.primary
                  : (dark ? Colors.white10 : Colors.grey.shade200),
          width: isActive ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Radio<String>(
                value: provider,
                groupValue: s.ai.provider,
                activeColor: SynapseColors.primary,
                onChanged: (_) => _setActiveProvider(provider),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: SynapseColors.gradientSubtle,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: SynapseIcon(
                    SynapseIcons.modelCube,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _providerNames[provider]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color:
                            isActive
                                ? SynapseColors.primary.withOpacity(0.1)
                                : Colors.grey.shade500.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isActive ? 'Active' : 'Inactive',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color:
                              isActive
                                  ? SynapseColors.primary
                                  : Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _selectedProviderForInput = provider;
                  });
                },
                icon: const SynapseIcon(
                  SynapseIcons.key,
                  size: 16,
                  color: SynapseColors.primary,
                ),
                label: const Text(
                  'Edit Key',
                  style: TextStyle(color: SynapseColors.primary),
                ),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () => _removeKey(provider),
                icon: const SynapseIcon(
                  SynapseIcons.trash,
                  size: 16,
                  color: SynapseColors.error,
                ),
                label: const Text(
                  'Remove',
                  style: TextStyle(color: SynapseColors.error),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
