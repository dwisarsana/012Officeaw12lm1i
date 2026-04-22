import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../mock/mock_data.dart';
import '../../models/workspace_design.dart';

import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // We'll mock the history data for now
    final List<WorkspaceDesign> history = [
      MockData.defaultLastProject,
      WorkspaceDesign(
        id: 'hist_1',
        title: 'Developer Corner Optimization',
        workspaceType: 'High-tech Workspace',
        efficiencyScore: 88,
        designStyle: 'Dark Mode Tech',
        lastModified: DateTime.now().subtract(const Duration(days: 5)),
      ),
      WorkspaceDesign(
        id: 'hist_2',
        title: 'Minimalist Startup Garage',
        workspaceType: 'Startup Creative Workspace',
        efficiencyScore: 82,
        designStyle: 'Industrial Modern',
        lastModified: DateTime.now().subtract(const Duration(days: 12)),
      ),
      WorkspaceDesign(
        id: 'hist_3',
        title: 'Home Office Phase 1',
        workspaceType: 'Remote Work Setup',
        efficiencyScore: 75,
        designStyle: 'Cozy Functional',
        lastModified: DateTime.now().subtract(const Duration(days: 30)),
      ),
    ];

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.cream,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Workspace Archive'),
            border: null,
            backgroundColor: AppTheme.cream,
            trailing: _FilterButton(),
          ),
          if (history.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Text(
                  'No saved workspaces yet.',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: AppTheme.mochaBrown,
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final item = history[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: _HistoryCard(design: item),
                  );
                }, childCount: history.length),
              ),
            ),
          const SliverPadding(
            padding: EdgeInsets.only(bottom: 100),
          ), // Bottom nav padding
        ],
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton();

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        // Show filter options
        showCupertinoModalPopup(
          context: context,
          builder: (BuildContext context) => CupertinoActionSheet(
            title: Text('Filter Workspaces'),
            actions: <CupertinoActionSheetAction>[
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Most Recent'),
              ),
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Highest Productivity'),
              ),
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Workspace Type'),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
          ),
        );
      },
      child: const Icon(
        CupertinoIcons.slider_horizontal_3,
        color: AppTheme.sageGreen,
      ),
    );
  }
}

class _HistoryCard extends StatefulWidget {
  final WorkspaceDesign design;

  const _HistoryCard({required this.design});

  @override
  State<_HistoryCard> createState() => _HistoryCardState();
}

class _HistoryCardState extends State<_HistoryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isHovered = true),
      onTapUp: (_) => setState(() => _isHovered = false),
      onTapCancel: () => setState(() => _isHovered = false),
      onTap: () {
        // Open history detail
      },
      child: AnimatedScale(
        scale: _isHovered ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeInOut,
        child: Container(
          decoration: AppTheme.cardDecoration,
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              // Thumbnail Placeholder
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.mochaBrown.withValues(alpha: 0.1),
                ),
                child: Icon(
                  CupertinoIcons.photo,
                  color: AppTheme.mochaBrown.withValues(alpha: 0.3),
                  size: 32,
                ),
              ),
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.design.title,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.espresso,
                                letterSpacing: -0.2,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.sageGreen.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${widget.design.efficiencyScore}',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.sageGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.design.workspaceType,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: AppTheme.mochaBrown.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        DateFormat(
                          'MMM d, yyyy',
                        ).format(widget.design.lastModified),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppTheme.mochaBrown.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
