import 'dart:io';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_routes.dart';
import '../services/auth_service.dart';
import '../services/local_storage_service.dart';
import '../models/complaint_model.dart';
import '../models/user_model.dart';

class StaffDashboardScreen extends StatefulWidget {
  final String role; // advisor, chairman, coordinator

  const StaffDashboardScreen({super.key, required this.role});

  @override
  State<StaffDashboardScreen> createState() => _StaffDashboardScreenState();
}

class _StaffDashboardScreenState extends State<StaffDashboardScreen> {
  final LocalStorageService _storage = LocalStorageService();
  final AuthService _authService = AuthService();
  UserModel? _user;
  List<ComplaintModel> _complaints = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStaffData();
  }

  Future<void> _loadStaffData() async {
    await _authService.initialize();
    _user = _authService.currentUser;

    if (_user != null) {
      List<ComplaintModel> list = [];
      if (widget.role == 'advisor') {
        list = await _storage.getAdvisorComplaints(_user!.uid);
      } else if (widget.role == 'chairman') {
        list = await _storage.getChairmanComplaints(_user!.uid);
      } else {
        list = await _storage.getCoordinatorComplaints(_user!.uid);
      }

      setState(() {
        _complaints = list;
        _isLoading = false;
      });
    }
  }

  Future<void> _updateStatus(ComplaintModel complaint, String newStatus) async {
    final updated = complaint.copyWith(
      status: newStatus,
      advisorId: widget.role == 'advisor' ? _user?.uid : complaint.advisorId,
      chairmanId: widget.role == 'chairman' ? _user?.uid : complaint.chairmanId,
      coordinatorId: widget.role == 'coordinator' ? _user?.uid : complaint.coordinatorId,
    );

    await _storage.updateComplaint(updated);
    _loadStaffData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.role.toUpperCase()} Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
        decoration: BoxDecoration(
        color: AppColors.primary),
              accountName: Text(_user?.name ?? ''),
              accountEmail: Text(_user?.email ?? ''),
              currentAccountPicture: const CircleAvatar(child: Icon(Icons.person_pin)),
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () async {
                await _authService.logout();
                if (!context.mounted) return;
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: _loadStaffData,
        child: _complaints.isEmpty
            ? const Center(child: Text('No complaints assigned currently.'))
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _complaints.length,
          itemBuilder: (ctx, index) {
            final item = _complaints[index];
            final fileExists = item.imagePath.isNotEmpty && File(item.imagePath).existsSync();

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text('Category: ${item.category} | Status: ${item.status}', style: const TextStyle(color: AppColors.textSecondary)),
                    const SizedBox(height: 8),
                    Text(item.description),
                    if (fileExists) ...[
                      const SizedBox(height: 12),
                      Image.file(File(item.imagePath), height: 120, width: double.infinity, fit: BoxFit.cover),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: AppColors.statusReview),
                          onPressed: () => _updateStatus(item, '${widget.role.capitalize()} Review'),
                          child: const Text('Review', style: TextStyle(color: Colors.white)),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: AppColors.statusApproved),
                          onPressed: () => _updateStatus(item, 'Approved'),
                          child: const Text('Approve', style: TextStyle(color: Colors.white)),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: AppColors.statusRejected),
                          onPressed: () => _updateStatus(item, 'Rejected'),
                          child: const Text('Reject', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}