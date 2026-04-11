/// 用户数据模型
class UserModel {
  /// 用户ID
  final String id;
  
  /// 用户名
  final String name;
  
  /// 用户邮箱
  final String email;
  
  /// 用户头像URL
  final String? avatarUrl;
  
  /// 公司名称
  final String? companyName;
  
  /// 用户角色
  final String role;
  
  /// 注册时间
  final DateTime createdAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.companyName,
    this.role = 'user',
    required this.createdAt,
  });

  /// 从JSON创建用户模型
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatar_url'] as String?,
      companyName: json['company_name'] as String?,
      role: json['role'] as String? ?? 'user',
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar_url': avatarUrl,
      'company_name': companyName,
      'role': role,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// 复制并修改某些字段
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? companyName,
    String? role,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      companyName: companyName ?? this.companyName,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email)';
  }
}
