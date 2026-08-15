import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/complaint_model.dart';

class LocalStorageService {
  static const String keyUsers = 'cms_users';
  static const String keyComplaints = 'cms_complaints';
  static const String keyCurrentUser = 'cms_current_user';

  // Singleton Instance
  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  // ---------------- USER METHODS ----------------

  Future<List<UserModel>> getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final rawJson = prefs.getString(keyUsers);
    if (rawJson == null || rawJson.isEmpty) return [];

    final List<dynamic> list = jsonDecode(rawJson);
    return list.map((item) => UserModel.fromMap(item)).toList();
  }

  Future<void> saveUser(UserModel user) async {
    final users = await getUsers();
    users.removeWhere((u) => u.uid == user.uid || u.email == user.email);
    users.add(user);

    final prefs = await SharedPreferences.getInstance();
    final jsonList = users.map((u) => u.toMap()).toList();
    await prefs.setString(keyUsers, jsonEncode(jsonList));
  }

  Future<void> updateUser(UserModel user) async {
    await saveUser(user);
  }

  Future<UserModel?> getUserByEmail(String email) async {
    final users = await getUsers();
    try {
      return users.firstWhere(
            (u) => u.email.trim().toLowerCase() == email.trim().toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<UserModel?> getUser(String uid) async {
    final users = await getUsers();
    try {
      return users.firstWhere((u) => u.uid == uid);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCurrentUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyCurrentUser, jsonEncode(user.toMap()));
  }

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final rawJson = prefs.getString(keyCurrentUser);
    if (rawJson == null || rawJson.isEmpty) return null;
    return UserModel.fromMap(jsonDecode(rawJson));
  }

  Future<void> clearCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyCurrentUser);
  }

  // ---------------- COMPLAINT METHODS ----------------

  Future<List<ComplaintModel>> getComplaints() async {
    final prefs = await SharedPreferences.getInstance();
    final rawJson = prefs.getString(keyComplaints);
    if (rawJson == null || rawJson.isEmpty) return [];

    final List<dynamic> list = jsonDecode(rawJson);
    return list.map((item) => ComplaintModel.fromMap(item)).toList();
  }

  Future<void> submitComplaint(ComplaintModel complaint) async {
    final complaints = await getComplaints();
    complaints.add(complaint);

    final prefs = await SharedPreferences.getInstance();
    final jsonList = complaints.map((c) => c.toMap()).toList();
    await prefs.setString(keyComplaints, jsonEncode(jsonList));
  }

  Future<ComplaintModel?> getComplaint(String complaintId) async {
    final complaints = await getComplaints();
    try {
      return complaints.firstWhere((c) => c.complaintId == complaintId);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateComplaint(ComplaintModel complaint) async {
    final complaints = await getComplaints();
    final index = complaints.indexWhere((c) => c.complaintId == complaint.complaintId);
    if (index != -1) {
      complaints[index] = complaint;
      final prefs = await SharedPreferences.getInstance();
      final jsonList = complaints.map((c) => c.toMap()).toList();
      await prefs.setString(keyComplaints, jsonEncode(jsonList));
    }
  }

  Future<void> deleteComplaint(String complaintId) async {
    final complaints = await getComplaints();
    complaints.removeWhere((c) => c.complaintId == complaintId);

    final prefs = await SharedPreferences.getInstance();
    final jsonList = complaints.map((c) => c.toMap()).toList();
    await prefs.setString(keyComplaints, jsonEncode(jsonList));
  }

  // Role Specific Complaints
  Future<List<ComplaintModel>> getStudentComplaints(String studentId) async {
    final complaints = await getComplaints();
    return complaints.where((c) => c.studentId == studentId).toList();
  }

  Future<List<ComplaintModel>> getAdvisorComplaints(String advisorId) async {
    final complaints = await getComplaints();
    return complaints.where((c) => c.advisorId == advisorId || c.status == 'Submitted' || c.status == 'Advisor Review').toList();
  }

  Future<List<ComplaintModel>> getChairmanComplaints(String chairmanId) async {
    final complaints = await getComplaints();
    return complaints.where((c) => c.chairmanId == chairmanId || c.status == 'Chairman Review').toList();
  }

  Future<List<ComplaintModel>> getCoordinatorComplaints(String coordinatorId) async {
    final complaints = await getComplaints();
    return complaints.where((c) => c.coordinatorId == coordinatorId || c.status == 'Coordinator Review').toList();
  }

  // Admin Conveniences
  Future<List<UserModel>> getAllUsers() async => getUsers();
  Future<List<ComplaintModel>> getAllComplaints() async => getComplaints();
}