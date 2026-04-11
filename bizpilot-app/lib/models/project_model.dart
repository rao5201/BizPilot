/// 项目状态枚举
enum ProjectStatus {
  /// 进行中
  inProgress,
  
  /// 已完成
  completed,
  
  /// 已暂停
  paused,
  
  /// 已取消
  cancelled,
}

/// 项目数据模型
class ProjectModel {
  /// 项目ID
  final String id;
  
  /// 项目名称
  final String name;
  
  /// 项目描述
  final String? description;
  
  /// 项目状态
  final ProjectStatus status;
  
  /// 进度百分比 (0-100)
  final int progress;
  
  /// 开始日期
  final DateTime startDate;
  
  /// 截止日期
  final DateTime? dueDate;
  
  /// 项目负责人
  final String? assignee;
  
  /// 项目颜色标签
  final int colorValue;

  const ProjectModel({
    required this.id,
    required this.name,
    this.description,
    required this.status,
    required this.progress,
    required this.startDate,
    this.dueDate,
    this.assignee,
    this.colorValue = 0xFF3b82f6,
  });

  /// 获取状态显示文本
  String get statusText {
    switch (status) {
      case ProjectStatus.inProgress:
        return '进行中';
      case ProjectStatus.completed:
        return '已完成';
      case ProjectStatus.paused:
        return '已暂停';
      case ProjectStatus.cancelled:
        return '已取消';
    }
  }

  /// 是否逾期
  bool get isOverdue {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate!) && status == ProjectStatus.inProgress;
  }

  /// 从JSON创建项目模型
  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      status: ProjectStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => ProjectStatus.inProgress,
      ),
      progress: json['progress'] as int? ?? 0,
      startDate: DateTime.parse(json['start_date'] as String),
      dueDate: json['due_date'] != null 
          ? DateTime.parse(json['due_date'] as String) 
          : null,
      assignee: json['assignee'] as String?,
      colorValue: json['color_value'] as int? ?? 0xFF3b82f6,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'status': status.name,
      'progress': progress,
      'start_date': startDate.toIso8601String(),
      'due_date': dueDate?.toIso8601String(),
      'assignee': assignee,
      'color_value': colorValue,
    };
  }

  /// 复制并修改某些字段
  ProjectModel copyWith({
    String? id,
    String? name,
    String? description,
    ProjectStatus? status,
    int? progress,
    DateTime? startDate,
    DateTime? dueDate,
    String? assignee,
    int? colorValue,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      startDate: startDate ?? this.startDate,
      dueDate: dueDate ?? this.dueDate,
      assignee: assignee ?? this.assignee,
      colorValue: colorValue ?? this.colorValue,
    );
  }

  @override
  String toString() {
    return 'ProjectModel(id: $id, name: $name, progress: $progress%)';
  }
}
