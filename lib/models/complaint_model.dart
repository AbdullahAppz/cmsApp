class ComplaintModel {
  final String complaintId;
  final String studentId;
  final String title;
  final String category;
  final String description;
  final String imagePath;
  final String status; // Submitted, Advisor Review, Chairman Review, Coordinator Review, Approved, Completed, Rejected
  final DateTime createdAt;
  final String advisorId;
  final String chairmanId;
  final String coordinatorId;
  final String assignedOfficer;

  ComplaintModel({
    required this.complaintId,
    required this.studentId,
    required this.title,
    required this.category,
    required this.description,
    this.imagePath = '',
    this.status = 'Submitted',
    DateTime? createdAt,
    this.advisorId = '',
    this.chairmanId = '',
    this.coordinatorId = '',
    this.assignedOfficer = '',
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'complaintId': complaintId,
      'studentId': studentId,
      'title': title,
      'category': category,
      'description': description,
      'imagePath': imagePath,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'advisorId': advisorId,
      'chairmanId': chairmanId,
      'coordinatorId': coordinatorId,
      'assignedOfficer': assignedOfficer,
    };
  }

  factory ComplaintModel.fromMap(Map<String, dynamic> map) {
    return ComplaintModel(
      complaintId: map['complaintId'] ?? '',
      studentId: map['studentId'] ?? '',
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      imagePath: map['imagePath'] ?? '',
      status: map['status'] ?? 'Submitted',
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
      advisorId: map['advisorId'] ?? '',
      chairmanId: map['chairmanId'] ?? '',
      coordinatorId: map['coordinatorId'] ?? '',
      assignedOfficer: map['assignedOfficer'] ?? '',
    );
  }

  ComplaintModel copyWith({
    String? complaintId,
    String? studentId,
    String? title,
    String? category,
    String? description,
    String? imagePath,
    String? status,
    DateTime? createdAt,
    String? advisorId,
    String? chairmanId,
    String? coordinatorId,
    String? assignedOfficer,
  }) {
    return ComplaintModel(
      complaintId: complaintId ?? this.complaintId,
      studentId: studentId ?? this.studentId,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      advisorId: advisorId ?? this.advisorId,
      chairmanId: chairmanId ?? this.chairmanId,
      coordinatorId: coordinatorId ?? this.coordinatorId,
      assignedOfficer: assignedOfficer ?? this.assignedOfficer,
    );
  }
}