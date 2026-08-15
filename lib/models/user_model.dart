class UserModel {
  final String uid;
  final String name;
  final String email;
  final String password;
  final String rollNo;
  final String department;
  final String batch;
  final String role; // student, advisor, chairman, coordinator, admin
  final String imagePath;
  final DateTime createdAt;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.password,
    this.rollNo = '',
    required this.department,
    this.batch = '',
    required this.role,
    this.imagePath = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'password': password,
      'rollNo': rollNo,
      'department': department,
      'batch': batch,
      'role': role,
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      rollNo: map['rollNo'] ?? '',
      department: map['department'] ?? '',
      batch: map['batch'] ?? '',
      role: map['role'] ?? 'student',
      imagePath: map['imagePath'] ?? '',
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? password,
    String? rollNo,
    String? department,
    String? batch,
    String? role,
    String? imagePath,
    DateTime? createdAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      rollNo: rollNo ?? this.rollNo,
      department: department ?? this.department,
      batch: batch ?? this.batch,
      role: role ?? this.role,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}