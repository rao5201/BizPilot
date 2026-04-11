import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// 更多设置页面
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 顶部标题
            SliverToBoxAdapter(
              child: _buildHeader(),
            ),
            // 用户信息卡片
            SliverToBoxAdapter(
              child: _buildUserCard(),
            ),
            // 功能菜单
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // 系统功能
                  _buildSectionTitle('系统'),
                  _buildMenuCard([
                    _MenuItem(
                      icon: Icons.person_outline_rounded,
                      title: '账户设置',
                      subtitle: '管理您的账户信息',
                    ),
                    _MenuItem(
                      icon: Icons.notifications_outlined,
                      title: '通知设置',
                      subtitle: '配置推送通知',
                    ),
                    _MenuItem(
                      icon: Icons.security_outlined,
                      title: '隐私与安全',
                      subtitle: '数据加密与权限管理',
                    ),
                  ]),
                  const SizedBox(height: 24),
                  // 通用设置
                  _buildSectionTitle('通用'),
                  _buildMenuCard([
                    _MenuItem(
                      icon: Icons.palette_outlined,
                      title: '外观主题',
                      subtitle: '深色/浅色模式',
                    ),
                    _MenuItem(
                      icon: Icons.language_outlined,
                      title: '语言设置',
                      subtitle: '简体中文',
                    ),
                    _MenuItem(
                      icon: Icons.storage_outlined,
                      title: '数据管理',
                      subtitle: '缓存与存储空间',
                    ),
                  ]),
                  const SizedBox(height: 24),
                  // 支持
                  _buildSectionTitle('支持'),
                  _buildMenuCard([
                    _MenuItem(
                      icon: Icons.help_outline_rounded,
                      title: '帮助中心',
                      subtitle: '常见问题与解答',
                    ),
                    _MenuItem(
                      icon: Icons.feedback_outlined,
                      title: '意见反馈',
                      subtitle: '向我们提出建议',
                    ),
                    _MenuItem(
                      icon: Icons.info_outline_rounded,
                      title: '关于我们',
                      subtitle: '版本 1.0.0',
                    ),
                  ]),
                  const SizedBox(height: 32),
                  // 退出登录按钮
                  _buildLogoutButton(),
                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建顶部标题
  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Text(
        '更多设置',
        style: TextStyle(
          color: AppTheme.primaryText,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// 构建用户信息卡片
  Widget _buildUserCard() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // 头像
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: 36,
            ),
          ),
          const SizedBox(width: 16),
          // 用户信息
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '商业精英',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'elite@bizpilot.ai',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    '专业版会员',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 编辑按钮
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.edit_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  /// 构建区域标题
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.secondaryText,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  /// 构建菜单卡片
  Widget _buildMenuCard(List<_MenuItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: List.generate(items.length * 2 - 1, (index) {
          if (index.isOdd) {
            // 分隔线
            return Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              color: AppTheme.border,
            );
          }
          // 菜单项
          final item = items[index ~/ 2];
          return _buildMenuItem(item);
        }),
      ),
    );
  }

  /// 构建菜单项
  Widget _buildMenuItem(_MenuItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // 图标
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              item.icon,
              color: AppTheme.accent,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          // 文字
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    color: AppTheme.primaryText,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    color: AppTheme.secondaryText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          // 箭头
          const Icon(
            Icons.chevron_right_rounded,
            color: AppTheme.secondaryText,
            size: 24,
          ),
        ],
      ),
    );
  }

  /// 构建退出登录按钮
  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.negative.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.logout_rounded,
            color: AppTheme.negative,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            '退出登录',
            style: TextStyle(
              color: AppTheme.negative,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// 菜单项数据类
class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}
