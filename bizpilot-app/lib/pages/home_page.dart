import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/metric_card.dart';
import '../utils/constants.dart';
import '../utils/routes.dart';

/// 首页仪表盘页面
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 顶部欢迎区域
            SliverToBoxAdapter(
              child: _buildHeader(),
            ),
            // 主要内容
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // 总收入卡片
                  RevenueCard(
                    totalRevenue: AppConstants.mockTotalRevenue,
                    growthRate: AppConstants.mockRevenueGrowth,
                    onTap: () => context.go(AppRoutes.analytics),
                  ),
                  const SizedBox(height: 24),
                  // 指标卡片网格
                  _buildMetricsGrid(),
                  const SizedBox(height: 24),
                  // 快捷操作
                  _buildQuickActions(context),
                  const SizedBox(height: 24),
                  // AI洞察区域
                  _buildAIInsights(),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建顶部欢迎区域
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          // 头像
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          // 欢迎文本
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '欢迎回来',
                  style: TextStyle(
                    color: AppTheme.secondaryText,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  AppConstants.mockUserName,
                  style: const TextStyle(
                    color: AppTheme.primaryText,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // 通知按钮
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.border),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(
                    Icons.notifications_outlined,
                    color: AppTheme.primaryText,
                    size: 22,
                  ),
                ),
                // 通知标记
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppTheme.negative,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 构建指标卡片网格
  Widget _buildMetricsGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 标题
        const Text(
          '关键指标',
          style: TextStyle(
            color: AppTheme.primaryText,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 14),
        // 卡片网格
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            // 客户数量
            MetricCard(
              title: '客户数量',
              value: AppConstants.mockCustomerCount.toString(),
              changeRate: 8.3,
              icon: Icons.people_outline_rounded,
            ),
            // 活跃任务
            MetricCard(
              title: '活跃任务',
              value: AppConstants.mockTaskCount.toString(),
              changeRate: -3.2,
              icon: Icons.task_alt_rounded,
            ),
            // AI洞察
            MetricCard(
              title: 'AI洞察',
              value: AppConstants.mockInsightCount.toString(),
              changeRate: 15.0,
              icon: Icons.lightbulb_outline_rounded,
            ),
            // 转化率
            MetricCard(
              title: '转化率',
              value: '24.5%',
              changeRate: 5.7,
              icon: Icons.trending_up_rounded,
            ),
          ],
        ),
      ],
    );
  }

  /// 构建快捷操作区域
  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 标题
        const Text(
          '快捷操作',
          style: TextStyle(
            color: AppTheme.primaryText,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 14),
        // 操作按钮
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                icon: Icons.add_circle_outline_rounded,
                label: '新建项目',
                color: AppTheme.accent,
                onTap: () => context.go(AppRoutes.projects),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: Icons.smart_toy_outlined,
                label: 'AI助手',
                color: const Color(0xFF8b5cf6),
                onTap: () => context.go(AppRoutes.aiAssistant),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: Icons.analytics_outlined,
                label: '数据报告',
                color: const Color(0xFF22c55e),
                onTap: () => context.go(AppRoutes.analytics),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// 构建操作按钮
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(
                color: AppTheme.primaryText,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建AI洞察区域
  Widget _buildAIInsights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 标题和查看更多
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'AI 洞察',
              style: TextStyle(
                color: AppTheme.primaryText,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                '查看更多',
                style: TextStyle(
                  color: AppTheme.accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // 洞察卡片
        _buildInsightCard(
          icon: Icons.trending_up_rounded,
          iconColor: AppTheme.positive,
          title: '收入增长分析',
          content: '本月收入增长12.5%，主要来源于新客户订单，建议持续优化客户获取渠道。',
        ),
        const SizedBox(height: 12),
        _buildInsightCard(
          icon: Icons.warning_amber_rounded,
          iconColor: Colors.orange,
          title: '项目风险提示',
          content: '数据分析平台项目进度滞后14%，建议增加资源投入或调整项目计划。',
        ),
      ],
    );
  }

  /// 构建洞察卡片
  Widget _buildInsightCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 图标
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          // 内容
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppTheme.primaryText,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  content,
                  style: const TextStyle(
                    color: AppTheme.secondaryText,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
