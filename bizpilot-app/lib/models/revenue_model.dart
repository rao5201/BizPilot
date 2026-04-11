/// 收入数据模型
class RevenueModel {
  /// 总收入金额
  final double totalRevenue;
  
  /// 收入增长率(百分比)
  final double growthRate;
  
  /// 目标收入
  final double targetRevenue;
  
  /// 货币类型
  final String currency;
  
  /// 数据更新时间
  final DateTime updatedAt;

  const RevenueModel({
    required this.totalRevenue,
    required this.growthRate,
    required this.targetRevenue,
    this.currency = 'USD',
    required this.updatedAt,
  });

  /// 计算目标完成度
  double get completionRate => 
      targetRevenue > 0 ? (totalRevenue / targetRevenue * 100) : 0;

  /// 是否达成目标
  bool get isTargetAchieved => totalRevenue >= targetRevenue;

  /// 从JSON创建收入模型
  factory RevenueModel.fromJson(Map<String, dynamic> json) {
    return RevenueModel(
      totalRevenue: (json['total_revenue'] as num).toDouble(),
      growthRate: (json['growth_rate'] as num).toDouble(),
      targetRevenue: (json['target_revenue'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'total_revenue': totalRevenue,
      'growth_rate': growthRate,
      'target_revenue': targetRevenue,
      'currency': currency,
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// 复制并修改某些字段
  RevenueModel copyWith({
    double? totalRevenue,
    double? growthRate,
    double? targetRevenue,
    String? currency,
    DateTime? updatedAt,
  }) {
    return RevenueModel(
      totalRevenue: totalRevenue ?? this.totalRevenue,
      growthRate: growthRate ?? this.growthRate,
      targetRevenue: targetRevenue ?? this.targetRevenue,
      currency: currency ?? this.currency,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'RevenueModel(total: $totalRevenue, growth: $growthRate%)';
  }
}

/// 收入趋势数据点
class RevenueDataPoint {
  /// 日期
  final DateTime date;
  
  /// 收入金额
  final double revenue;

  const RevenueDataPoint({
    required this.date,
    required this.revenue,
  });

  /// 从JSON创建数据点
  factory RevenueDataPoint.fromJson(Map<String, dynamic> json) {
    return RevenueDataPoint(
      date: DateTime.parse(json['date'] as String),
      revenue: (json['revenue'] as num).toDouble(),
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'revenue': revenue,
    };
  }
}
