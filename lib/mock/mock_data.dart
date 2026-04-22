import '../models/workspace_design.dart';

class MockData {
  static final List<WorkspaceDesign> workspacePresets = [
    WorkspaceDesign(
      id: 'preset_1',
      title: 'Earthy Organized Office',
      workspaceType: 'Minimal Focus Studio',
      efficiencyScore: 92,
      designStyle: 'Rustic & Cozy',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_modern.png',
    ),
    WorkspaceDesign(
      id: 'preset_2',
      title: 'Executive Natural Office',
      workspaceType: 'Executive Office',
      efficiencyScore: 95,
      designStyle: 'Elegant Earth Tones',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_exec.png',
    ),
    WorkspaceDesign(
      id: 'preset_3',
      title: 'Creative Greenery Workspace',
      workspaceType: 'Creative Workspace',
      efficiencyScore: 88,
      designStyle: 'Organized Open Space',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_creative.png',
    ),
    WorkspaceDesign(
      id: 'preset_4',
      title: 'Cozy Remote Setup',
      workspaceType: 'Remote Work Setup',
      efficiencyScore: 90,
      designStyle: 'Warm Wooden Finishes',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_remote.png',
    ),
    WorkspaceDesign(
      id: 'preset_5',
      title: 'Natural Boardroom',
      workspaceType: 'Boardroom',
      efficiencyScore: 98,
      designStyle: 'Tiered Plant Decor',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_boardroom.png',
    ),
    WorkspaceDesign(
      id: 'preset_6',
      title: 'Focused Development Den',
      workspaceType: 'High-tech Workspace',
      efficiencyScore: 96,
      designStyle: 'Sleek Metal Organizers',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_tech.png',
    ),
    WorkspaceDesign(
      id: 'preset_7',
      title: 'Premium Glass Office',
      workspaceType: 'Luxury Leadership',
      efficiencyScore: 94,
      designStyle: 'Glass & Greenery',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_luxury.png',
    ),
    WorkspaceDesign(
      id: 'preset_8',
      title: 'Productivity Zen Studio',
      workspaceType: 'Focus Studio',
      efficiencyScore: 99,
      designStyle: 'Earthy Minimal',
      lastModified: DateTime.now(),
      imagePath: 'assets/images/preset_focus.png',
    ),
  ];

  static WorkspaceDesign defaultLastProject = WorkspaceDesign(
    id: 'last_1',
    title: 'Home Office Reorganization',
    workspaceType: 'Executive Office',
    efficiencyScore: 94,
    designStyle: 'Earthy Professional',
    lastModified: DateTime.now().subtract(const Duration(days: 2)),
  );
}
