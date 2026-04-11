import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// AI对话气泡类型
enum ChatBubbleType {
  /// 用户消息
  user,
  
  /// AI回复
  ai,
}

/// AI对话气泡组件
class AIChatBubble extends StatelessWidget {
  /// 消息内容
  final String message;
  
  /// 气泡类型
  final ChatBubbleType type;
  
  /// 发送时间
  final DateTime? time;

  const AIChatBubble({
    super.key,
    required this.message,
    required this.type,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = type == ChatBubbleType.user;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: 
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // AI头像
          if (!isUser) ...[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: AppTheme.aiGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
          ],
          // 气泡
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser ? AppTheme.accent : AppTheme.cardBg,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                ),
                border: isUser 
                    ? null 
                    : Border.all(color: AppTheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 消息内容
                  Text(
                    message,
                    style: TextStyle(
                      color: isUser ? Colors.white : AppTheme.primaryText,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  // 时间戳
                  if (time != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _formatTime(time!),
                      style: TextStyle(
                        color: isUser 
                            ? Colors.white70 
                            : AppTheme.secondaryText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          // 用户头像
          if (isUser) ...[
            const SizedBox(width: 12),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppTheme.cardBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.border),
              ),
              child: const Icon(
                Icons.person_rounded,
                color: AppTheme.secondaryText,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }

/// 格式化时间
  String _formatTime(DateTime time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

/// 快捷问题气泡
class QuickQuestionBubble extends StatelessWidget {
  /// 问题文本
  final String text;
  
  /// 点击回调
  final VoidCallback onTap;

  const QuickQuestionBubble({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.accent.withValues(alpha: 0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.auto_awesome_rounded,
              color: AppTheme.accent,
              size: 14,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                style: const TextStyle(
                  color: AppTheme.primaryText,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
