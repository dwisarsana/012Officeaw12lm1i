import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _appearanceMode = 'Earthy Workspace';
  String _animationMode = 'Balanced';
  bool _hapticFeedback = true;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.cream,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Workspace Control'),
            border: null,
            backgroundColor: AppTheme.cream,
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
                      'Bright Office',
                      trailing: _appearanceMode == 'Bright Office'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.sageGreen,
                            )
                          : null,
                      onTap: () =>
                          setState(() => _appearanceMode = 'Bright Office'),
                    ),
                    _buildSettingsRow(
                      'Cozy Dark',
                      trailing: _appearanceMode == 'Cozy Dark'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.sageGreen,
                            )
                          : null,
                      onTap: () =>
                          setState(() => _appearanceMode = 'Cozy Dark'),
                    ),
                    _buildSettingsRow(
                      'Earthy Workspace',
                      isLast: true,
                      trailing: _appearanceMode == 'Earthy Workspace'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.sageGreen,
                            )
                          : null,
                      onTap: () =>
                          setState(() => _appearanceMode = 'Earthy Workspace'),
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
                              color: AppTheme.sageGreen,
                            )
                          : null,
                      onTap: () => setState(() => _animationMode = 'Subtle'),
                    ),
                    _buildSettingsRow(
                      'Balanced',
                      trailing: _animationMode == 'Balanced'
                          ? const Icon(
                              CupertinoIcons.checkmark_alt,
                              color: AppTheme.sageGreen,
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
                              color: AppTheme.sageGreen,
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
                        activeTrackColor: AppTheme.sageGreen,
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
                            title: Text('Reset All Data?'),
                            content: Text(
                              'This will clear all your workspace designs and settings. This action cannot be undone.',
                            ),
                            actions: [
                              CupertinoDialogAction(
                                child: Text('Cancel'),
                                onPressed: () => Navigator.pop(context),
                              ),
                              CupertinoDialogAction(
                                isDestructiveAction: true,
                                child: Text('Reset'),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Call shared prefs reset
                                },
                              ),
                            ],
                          ),
                        );
                      },
                      child: Text(
                        'Reset All Data',
                        style: GoogleFonts.inter(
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
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppTheme.mochaBrown.withValues(alpha: 0.5),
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
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppTheme.mochaBrown.withValues(alpha: 0.5),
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
    return _SettingsRow(
      title: title,
      trailing: trailing,
      onTap: onTap,
      isLast: isLast,
    );
  }
}

class _SettingsRow extends StatefulWidget {
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isLast;

  const _SettingsRow({
    required this.title,
    this.trailing,
    this.onTap,
    this.isLast = false,
  });

  @override
  State<_SettingsRow> createState() => _SettingsRowState();
}

class _SettingsRowState extends State<_SettingsRow> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isHovered = true),
      onTapUp: (_) => setState(() => _isHovered = false),
      onTapCancel: () => setState(() => _isHovered = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        color: _isHovered
            ? AppTheme.softBeige.withValues(alpha: 0.5)
            : CupertinoColors.white,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            border: widget.isLast
                ? null
                : const Border(
                    bottom: BorderSide(color: AppTheme.softBeige, width: 0.5),
                  ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: AppTheme.espresso,
                ),
              ),
              if (widget.trailing != null) widget.trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
