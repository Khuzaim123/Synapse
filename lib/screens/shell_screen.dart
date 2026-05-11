import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/screens/chat/chat_screen.dart';
import 'package:synapse/screens/home/home_screen.dart';
import 'package:synapse/screens/profile/profile_screen.dart';
import 'package:synapse/screens/settings/settings_screen.dart';
import 'package:synapse/utils/svg_icons.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => ShellScreenState();
}

class ShellScreenState extends State<ShellScreen> {
  int _index = 0;

  void switchTab(int index) {
    setState(() => _index = index);
  }

  List<Widget> get _screens => [
    HomeScreen(onTabSwitch: switchTab),
    const ChatScreen(),
    const SettingsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: KeyedSubtree(key: ValueKey(_index), child: _screens[_index]),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _index,
        onTap: switchTab,
      ),
    );
  }
}

class CustomBottomNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  final List<String> _icons = [
    SynapseIcons.home,
    SynapseIcons.chat,
    SynapseIcons.settings,
    SynapseIcons.profile,
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color:
            dark
                ? const Color(0xFF1F2937).withOpacity(0.8)
                : Colors.white.withOpacity(0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Stack(
            children: [
              // Sliding Indicator
              AnimatedPositioned(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                left: _getIndicatorLeftPosition(context, widget.currentIndex),
                top: 8,
                bottom: 8,
                child: Container(
                  width: _getTabWidth(context),
                  decoration: BoxDecoration(
                    color: SynapseColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              // Icons Layer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(_icons.length, (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => widget.onTap(index),
                      behavior: HitTestBehavior.opaque,
                      child: Center(
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 250),
                          scale: widget.currentIndex == index ? 1.15 : 1.0,
                          curve: Curves.easeOutBack,
                          child: SvgPicture.string(
                            _icons[index],
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              widget.currentIndex == index
                                  ? SynapseColors.primary
                                  : Colors.grey.shade500,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _getTabWidth(BuildContext context) {
    return (MediaQuery.of(context).size.width - 32) / _icons.length;
  }

  double _getIndicatorLeftPosition(BuildContext context, int index) {
    return index * _getTabWidth(context);
  }
}
