import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _appearanceMode = 'Soft Neutral Workspace';
  String _animationMode = 'Balanced';
  bool _hapticFeedback = true;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.pearlWhite,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Workspace Control'),
            border: null,
            backgroundColor: AppTheme.pearlWhite,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('Appearance Mode'),
                  _buildListSection([
                    _buildSettingsRow(
                      'Light Office',
                      trailing: _appearanceMode == 'Light Office'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.steelBlue,
                            )
                          : null,
                      onTap: () =>
                          setState(() => _appearanceMode = 'Light Office'),
                    ),
                    _buildSettingsRow(
                      'Professional Dark',
                      trailing: _appearanceMode == 'Professional Dark'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.steelBlue,
                            )
                          : null,
                      onTap: () =>
                          setState(() => _appearanceMode = 'Professional Dark'),
                    ),
                    _buildSettingsRow(
                      'Soft Neutral Workspace',
                      isLast: true,
                      trailing: _appearanceMode == 'Soft Neutral Workspace'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.steelBlue,
                            )
                          : null,
                      onTap: () => setState(
                        () => _appearanceMode = 'Soft Neutral Workspace',
                      ),
                    ),
                  ]),

                  const SizedBox(height: 32),

                  _buildSectionHeader('Animation Level'),
                  _buildListSection([
                    _buildSettingsRow(
                      'Subtle',
                      trailing: _animationMode == 'Subtle'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.steelBlue,
                            )
                          : null,
                      onTap: () => setState(() => _animationMode = 'Subtle'),
                    ),
                    _buildSettingsRow(
                      'Balanced',
                      trailing: _animationMode == 'Balanced'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.steelBlue,
                            )
                          : null,
                      onTap: () => setState(() => _animationMode = 'Balanced'),
                    ),
                    _buildSettingsRow(
                      'Dynamic',
                      isLast: true,
                      trailing: _animationMode == 'Dynamic'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.steelBlue,
                            )
                          : null,
                      onTap: () => setState(() => _animationMode = 'Dynamic'),
                    ),
                  ]),

                  const SizedBox(height: 32),

                  _buildListSection([
                    _buildSettingsRow(
                      'Haptic Feedback',
                      isLast: true,
                      trailing: CupertinoSwitch(
                        value: _hapticFeedback,
                        activeTrackColor: AppTheme.steelBlue,
                        onChanged: (value) =>
                            setState(() => _hapticFeedback = value),
                      ),
                      onTap: () =>
                          setState(() => _hapticFeedback = !_hapticFeedback),
                    ),
                  ]),

                  const SizedBox(height: 48),

                  Center(
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      color: AppTheme.errorRed.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      onPressed: () {
                        // Reset all data
                        showCupertinoDialog(
                          context: context,
                          builder: (context) => CupertinoAlertDialog(
                            title: const Text('Reset All Data?'),
                            content: const Text(
                              'This will clear all your workspace designs and settings. This action cannot be undone.',
                            ),
                            actions: [
                              CupertinoDialogAction(
                                child: const Text('Cancel'),
                                onPressed: () => Navigator.pop(context),
                              ),
                              CupertinoDialogAction(
                                isDestructiveAction: true,
                                child: const Text('Reset'),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Call shared prefs reset
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text(
                        'Reset All Data',
                        style: TextStyle(
                          fontFamily: '.SF Pro Display',
                          color: AppTheme.errorRed,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  Center(
                    child: Text(
                      'Office Room AI\nIntelligent Workspace Design Studio\nVersion 1.0.0',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: '.SF Pro Display',
                        fontSize: 12,
                        color: AppTheme.slateGray.withValues(alpha: 0.5),
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 100), // Padding for bottom nav
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontFamily: '.SF Pro Display',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppTheme.slateGray.withValues(alpha: 0.5),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildListSection(List<Widget> children) {
    return Container(
      decoration: AppTheme.cardDecoration,
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildSettingsRow(
    String title, {
    Widget? trailing,
    VoidCallback? onTap,
    bool isLast = false,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          border: isLast
              ? null
              : Border(
                  bottom: BorderSide(color: AppTheme.softGraphite, width: 0.5),
                ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontFamily: '.SF Pro Display',
                fontSize: 16,
                color: AppTheme.deepCharcoal,
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }
}
