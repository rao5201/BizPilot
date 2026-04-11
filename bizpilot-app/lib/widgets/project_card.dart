import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/project_model.dart';

/// 项目卡片组件
/// 用于展示单个项目的关键信息
class ProjectCard extends StatelessWidget {
  /// 项目数据
  final ProjectModel project;
  
  /// 点击回调
  final VoidCallback? onTap;

  const ProjectCard({
    super.key,
    required this.project,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 顶部：颜色标签和状态
            Row(
              children: [
                // 颜色标签
                Container(
                  width: 4,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Color(project.colorValue),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                // 项目名称
                Expanded(
                  child: Text(
                    project.name,
                    style: const TextStyle(
                      color: AppTheme.primaryText,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // 状态标签
                _buildStatusChip(),
              ],
            ),
            const SizedBox(height: 16),
            // 进度条
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '进度',
                      style: TextStyle(
                        color: AppTheme.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      '${project.progress}%',
                      style: TextStyle(
                        color: Color(project.colorValue),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // 进度条
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: project.progress / 100,
                    backgroundColor: AppTheme.border,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(project.colorValue),
                    ),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // 底部信息
            Row(
              children: [
                // 负责人
                if (project.assignee != null) ...[
                  Icon(
                    Icons.person_outline_rounded,
                    color: AppTheme.secondaryText,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    project.assignee!,
                    style: const TextStyle(
                      color: AppTheme.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
                // 截止日期
                if (project.dueDate != null) ...[
                  Icon(
                    project.isOverdue 
                        ? Icons.warning_amber_rounded 
                        : Icons.schedule_rounded,
                    color: project.isOverdue 
                        ? AppTheme.negative 
                        : AppTheme.secondaryText,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(project.dueDate!),
                    style: TextStyle(
                      color: project.isOverdue 
                          ? AppTheme.negative 
                          : AppTheme.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 构建状态标签
  Widget _buildStatusChip() {
    Color bgColor;
    Color textColor;
    
    switch (project.status) {
      case ProjectStatus.inProgress:
        bgColor = AppTheme.accent.withValues(alpha: 0.2);
        textColor = AppTheme.accent;
        break;
      case ProjectStatus.completed:
        bgColor = AppTheme.positive.withValues(alpha: 0.2);
        textColor = AppTheme.positive;
        break;
      case ProjectStatus.paused:
        bgColor = Colors.orange.withValues(alpha: 0.2);
        textColor = Colors.orange;
        break;
      case ProjectStatus.cancelled:
        bgColor = AppTheme.negative.withValues(alpha: 0.2);
        textColor = AppTheme.negative;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        project.statusText,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// 格式化日期
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now).inDays;
    
    if (difference == 0) {
      return '今天';
    } else if (difference == 1) {
      return '明天';
    } else if (difference == -1) {
      return '昨天';
    } else if (difference < 0) {
      return '${-difference}天前逾期';
    } else if (difference < 7) {
      return '${difference}天后';
    } else {
      return '${date.month}/${date.day}';
    }
  }
}
