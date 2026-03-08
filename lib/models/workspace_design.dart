class WorkspaceDesign {
  final String id;
  final String title;
  final String workspaceType;
  final int efficiencyScore;
  final String designStyle;
  final DateTime lastModified;
  final String? imagePath;

  WorkspaceDesign({
    required this.id,
    required this.title,
    required this.workspaceType,
    required this.efficiencyScore,
    required this.designStyle,
    required this.lastModified,
    this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'workspaceType': workspaceType,
      'efficiencyScore': efficiencyScore,
      'designStyle': designStyle,
      'lastModified': lastModified.toIso8601String(),
      'imagePath': imagePath,
    };
  }

  factory WorkspaceDesign.fromJson(Map<String, dynamic> json) {
    return WorkspaceDesign(
      id: json['id'] as String,
      title: json['title'] as String,
      workspaceType: json['workspaceType'] as String,
      efficiencyScore: json['efficiencyScore'] as int,
      designStyle: json['designStyle'] as String,
      lastModified: DateTime.parse(json['lastModified'] as String),
      imagePath: json['imagePath'] as String?,
    );
  }
}
