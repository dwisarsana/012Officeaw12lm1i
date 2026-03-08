import '../models/workspace_design.dart';

class MockData {
  static final List<WorkspaceDesign> workspacePresets = [
    WorkspaceDesign(
      id: 'preset_1',
      title: 'Modern Minimal Office',
      workspaceType: 'Minimal Focus Studio',
      efficiencyScore: 92,
      designStyle: 'Scandinavian Minimal',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_modern.png',
    ),
    WorkspaceDesign(
      id: 'preset_2',
      title: 'Executive Leadership Office',
      workspaceType: 'Executive Office',
      efficiencyScore: 95,
      designStyle: 'Luxury Corporate',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_exec.png',
    ),
    WorkspaceDesign(
      id: 'preset_3',
      title: 'Creative Startup Workspace',
      workspaceType: 'Creative Workspace',
      efficiencyScore: 88,
      designStyle: 'Industrial Modern',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_creative.png',
    ),
    WorkspaceDesign(
      id: 'preset_4',
      title: 'Remote Work Setup',
      workspaceType: 'Remote Work Setup',
      efficiencyScore: 90,
      designStyle: 'Cozy Functional',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_remote.png',
    ),
    WorkspaceDesign(
      id: 'preset_5',
      title: 'Corporate Boardroom',
      workspaceType: 'Boardroom',
      efficiencyScore: 98,
      designStyle: 'Sleek Corporate',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_boardroom.png',
    ),
    WorkspaceDesign(
      id: 'preset_6',
      title: 'Tech Developer Workspace',
      workspaceType: 'High-tech Workspace',
      efficiencyScore: 96,
      designStyle: 'Dark Mode Tech',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_tech.png',
    ),
    WorkspaceDesign(
      id: 'preset_7',
      title: 'Luxury Glass Office',
      workspaceType: 'Luxury Leadership',
      efficiencyScore: 94,
      designStyle: 'Glass Minimalist',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_luxury.png',
    ),
    WorkspaceDesign(
      id: 'preset_8',
      title: 'Productivity Focus Studio',
      workspaceType: 'Focus Studio',
      efficiencyScore: 99,
      designStyle: 'Zen Minimal',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_focus.png',
    ),
  ];

  static WorkspaceDesign defaultLastProject = WorkspaceDesign(
    id: 'last_1',
    title: 'HQ Corner Office Redesign',
    workspaceType: 'Executive Office',
    efficiencyScore: 94,
    designStyle: 'Modern Professional',
    lastModified: DateTime.now().subtract(const Duration(days: 2)),
  );
}
