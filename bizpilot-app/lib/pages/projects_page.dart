import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/project_model.dart';
import '../widgets/project_card.dart';

/// 项目管理页面
class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  // 当前筛选状态
  ProjectStatus? _selectedStatus;
  
  // 模拟项目数据
  final List<ProjectModel> _projects = [
    ProjectModel(
      id: '1',
      name: '移动应用开发',
      description: '开发新一代移动应用',
      status: ProjectStatus.inProgress,
      progress: 75,
      startDate: DateTime(2024, 1, 15),
      dueDate: DateTime(2024, 3, 30),
      assignee: '张三',
      colorValue: 0xFF3b82f6,
    ),
    ProjectModel(
      id: '2',
      name: '官网重构项目',
      description: '全新官网设计与开发',
      status: ProjectStatus.inProgress,
      progress: 45,
      startDate: DateTime(2024, 2, 1),
      dueDate: DateTime(2024, 4, 15),
      assignee: '李四',
      colorValue: 0xFF8b5cf6,
    ),
    ProjectModel(
      id: '3',
      name: '用户增长计划',
      description: '提升用户获取和留存',
      status: ProjectStatus.completed,
      progress: 100,
      startDate: DateTime(2024, 1, 1),
      dueDate: DateTime(2024, 2, 28),
      assignee: '王五',
      colorValue: 0xFF22c55e,
    ),
    ProjectModel(
      id: '4',
      name: '数据分析平台',
      description: '构建企业数据中台',
      status: ProjectStatus.paused,
      progress: 30,
      startDate: DateTime(2024, 2, 15),
      dueDate: DateTime(2024, 5, 1),
      assignee: '赵六',
      colorValue: 0xFFf59e0b,
    ),
    ProjectModel(
      id: '5',
      name: '营销自动化系统',
      description: '自动化营销流程',
      status: ProjectStatus.inProgress,
      progress: 60,
      startDate: DateTime(2024, 1, 20),
      dueDate: DateTime(2024, 4, 20),
      assignee: '孙七',
      colorValue: 0xFFec4899,
    ),
  ];

  /// 获取筛选后的项目
  List<ProjectModel> get _filteredProjects {
    if (_selectedStatus == null) return _projects;
    return _projects.where((p) => p.status == _selectedStatus).toList();
  }

  /// 获取统计信息
  Map<String, int> get _projectStats {
    return {
      '全部': _projects.length,
      '进行中': _projects.where((p) => p.status == ProjectStatus.inProgress).length,
      '已完成': _projects.where((p) => p.status == ProjectStatus.completed).length,
      '已暂停': _projects.where((p) => p.status == ProjectStatus.paused).length,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 顶部标题
            _buildHeader(),
            // 统计概览
            _buildStatsOverview(),
            // 筛选标签
            _buildFilterChips(),
            // 项目列表
            Expanded(
              child: _buildProjectList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateProjectDialog,
        backgroundColor: AppTheme.accent,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }

  /// 构建顶部标题
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          const Text(
            '项目管理',
            style: TextStyle(
              color: AppTheme.primaryText,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.sort_rounded,
                  color: AppTheme.secondaryText,
                  size: 18,
                ),
                const SizedBox(width: 6),
                const Text(
                  '排序',
                  style: TextStyle(
                    color: AppTheme.primaryText,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 构建统计概览
  Widget _buildStatsOverview() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('进行中', _projectStats['进行中'].toString(), AppTheme.accent),
          _buildDivider(),
          _buildStatItem('已完成', _projectStats['已完成'].toString(), AppTheme.positive),
          _buildDivider(),
          _buildStatItem('已暂停', _projectStats['已暂停'].toString(), Colors.orange),
        ],
      ),
    );
  }

  /// 构建统计项
  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.secondaryText,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  /// 构建分隔线
  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 40,
      color: AppTheme.border,
    );
  }

  /// 构建筛选标签
  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildFilterChip('全部', null),
          const SizedBox(width: 8),
          _buildFilterChip('进行中', ProjectStatus.inProgress),
          const SizedBox(width: 8),
          _buildFilterChip('已完成', ProjectStatus.completed),
          const SizedBox(width: 8),
          _buildFilterChip('已暂停', ProjectStatus.paused),
        ],
      ),
    );
  }

  /// 构建筛选标签
  Widget _buildFilterChip(String label, ProjectStatus? status) {
    final isSelected = _selectedStatus == status;
    return GestureDetector(
      onTap: () => setState(() => _selectedStatus = status),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.accent : AppTheme.cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.accent : AppTheme.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppTheme.secondaryText,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// 构建项目列表
  Widget _buildProjectList() {
    if (_filteredProjects.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.folder_open_rounded,
              color: AppTheme.secondaryText,
              size: 64,
            ),
            const SizedBox(height: 16),
            const Text(
              '暂无项目',
              style: TextStyle(
                color: AppTheme.secondaryText,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: _filteredProjects.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final project = _filteredProjects[index];
        return ProjectCard(
          project: project,
          onTap: () => _showProjectDetail(project),
        );
      },
    );
  }

  /// 显示项目详情
  void _showProjectDetail(ProjectModel project) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildProjectDetailSheet(project),
    );
  }

  /// 构建项目详情底部面板
  Widget _buildProjectDetailSheet(ProjectModel project) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 拖动指示器
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // 项目名称
          Text(
            project.name,
            style: const TextStyle(
              color: AppTheme.primaryText,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          // 状态
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.accent.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              project.statusText,
              style: TextStyle(
                color: AppTheme.accent,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 20),
          // 详情列表
          _buildDetailRow('负责人', project.assignee ?? '未分配'),
          _buildDetailRow('开始日期', _formatDate(project.startDate)),
          if (project.dueDate != null)
            _buildDetailRow('截止日期', _formatDate(project.dueDate!)),
          _buildDetailRow('完成进度', '${project.progress}%'),
          const SizedBox(height: 24),
          // 操作按钮
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('查看详情'),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.more_horiz_rounded,
                    color: AppTheme.primaryText,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 构建详情行
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.secondaryText,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.primaryText,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// 显示创建项目对话框
  void _showCreateProjectDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.cardBg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildCreateProjectSheet(),
    );
  }

  /// 构建创建项目面板
  Widget _buildCreateProjectSheet() {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        24,
        24,
        24 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 拖动指示器
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            '新建项目',
            style: TextStyle(
              color: AppTheme.primaryText,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          // 项目名称输入
          TextField(
            style: const TextStyle(color: AppTheme.primaryText),
            decoration: const InputDecoration(
              labelText: '项目名称',
              labelStyle: TextStyle(color: AppTheme.secondaryText),
            ),
          ),
          const SizedBox(height: 16),
          // 描述输入
          TextField(
            style: const TextStyle(color: AppTheme.primaryText),
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: '项目描述',
              labelStyle: TextStyle(color: AppTheme.secondaryText),
            ),
          ),
          const SizedBox(height: 24),
          // 创建按钮
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('创建项目'),
            ),
          ),
        ],
      ),
    );
  }

  /// 格式化日期
  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
