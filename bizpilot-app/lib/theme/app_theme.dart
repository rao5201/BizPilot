import 'package:flutter/material.dart';

/// BizPilot AI 应用主题配置
/// 包含所有设计规范中定义的颜色和样式
class AppTheme {
  // 禁止实例化
  AppTheme._();

  // ==================== 颜色定义 ====================
  
  /// 背景主色 - Slate 900
  static const Color primaryBg = Color(0xFF0f172a);
  
  /// 卡片背景 - Slate 800
  static const Color cardBg = Color(0xFF1e293b);
  
  /// 边框颜色 - Slate 700
  static const Color border = Color(0xFF334155);
  
  /// 主文字颜色 - Slate 50
  static const Color primaryText = Color(0xFFf8fafc);
  
  /// 次要文字颜色 - Slate 400
  static const Color secondaryText = Color(0xFF94a3b8);
  
  /// 品牌强调色 - Blue 500
  static const Color accent = Color(0xFF3b82f6);
  
  /// 正向指标色 - Green 500
  static const Color positive = Color(0xFF22c55e);
  
  /// 负向指标色 - Red 500
  static const Color negative = Color(0xFFef4444);

  // ==================== 渐变色定义 ====================
  
  /// 主渐变色
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3b82f6), Color(0xFF1d4ed8)],
  );

  /// AI助手渐变色
  static const LinearGradient aiGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF8b5cf6), Color(0xFF6d28d9)],
  );

  // ==================== 主题数据 ====================
  
  /// 获取暗色主题
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: primaryBg,
      colorScheme: const ColorScheme.dark(
        primary: accent,
        secondary: Color(0xFF8b5cf6),
        surface: cardBg,
        error: negative,
        onPrimary: primaryText,
        onSecondary: primaryText,
        onSurface: primaryText,
        onError: primaryText,
      ),
      // AppBar主题
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryBg,
        foregroundColor: primaryText,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: primaryText,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      // 卡片主题
      cardTheme: CardTheme(
        color: cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: border, width: 1),
        ),
      ),
      // 输入框主题
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: accent, width: 2),
        ),
        hintStyle: const TextStyle(color: secondaryText),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      // 底部导航栏主题
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: cardBg,
        selectedItemColor: accent,
        unselectedItemColor: secondaryText,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      // 文本主题
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: primaryText, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(color: primaryText, fontWeight: FontWeight.bold),
        displaySmall: TextStyle(color: primaryText, fontWeight: FontWeight.bold),
        headlineLarge: TextStyle(color: primaryText, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(color: primaryText, fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(color: primaryText, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(color: primaryText, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: primaryText, fontWeight: FontWeight.w500),
        titleSmall: TextStyle(color: primaryText, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: primaryText),
        bodyMedium: TextStyle(color: primaryText),
        bodySmall: TextStyle(color: secondaryText),
        labelLarge: TextStyle(color: primaryText, fontWeight: FontWeight.w500),
        labelMedium: TextStyle(color: secondaryText),
        labelSmall: TextStyle(color: secondaryText),
      ),
      // 分割线主题
      dividerTheme: const DividerThemeData(
        color: border,
        thickness: 1,
      ),
      // 图标主题
      iconTheme: const IconThemeData(
        color: primaryText,
        size: 24,
      ),
      // 浮动按钮主题
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: accent,
        foregroundColor: primaryText,
      ),
    );
  }
}
