import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_routes.dart';
import '../services/auth_service.dart';
import '../services/local_storage_service.dart';
import '../models/user_model.dart';
import '../models/complaint_model.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final LocalStorageService _storage = LocalStorageService();
  List<UserModel> _users = [];
  List<ComplaintModel> _complaints = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAdminData();
  }

  Future<void> _loadAdminData() async {
    final usersList = await _storage.getAllUsers();
    final complaintsList = await _storage.getAllComplaints();
    setState(() {
      _users = usersList;
      _complaints = complaintsList;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    final studentsCount = _users.where((u) => u.role == 'student').length;
    final advisorsCount = _users.where((u) => u.role == 'advisor').length;
    final pendingCount = _complaints.where((c) => c.status != 'Completed' && c.status != 'Approved').length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
        decoration: BoxDecoration(
        color: AppColors.primary),
              accountName: Text('System Administrator'),
              accountEmail: Text('admin@cms.edu'),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.admin_panel_settings)),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Dashboard'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('All Users'),
              onTap: () {
                Navigator.pop(context);
                _showUsersDialog();
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () async {
                await AuthService().logout();
                if (!context.mounted) return;
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _loadAdminData,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('System Metrics', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _statCard('Total Users', _users.length.toString(), Colors.blue, Icons.people),
                  _statCard('Students', studentsCount.toString(), Colors.indigo, Icons.school),
                  _statCard('Advisors', advisorsCount.toString(), Colors.teal, Icons.person_search),
                  _statCard('Complaints', _complaints.length.toString(), Colors.orange, Icons.report_problem),
                ],
              ),
              const SizedBox(height: 24),
              const Text('Recent Complaints', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _complaints.isEmpty
                  ? const Text('No complaints submitted.')
                  : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _complaints.length,
                itemBuilder: (context, idx) {
                  final item = _complaints[idx];
                  return Card(
                    child: ListTile(
                      title: Text(item.title),
                      subtitle: Text('Category: ${item.category} | Status: ${item.status}'),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String title, String count, Color color, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            Text(count, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  void _showUsersDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Registered Users'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _users.length,
            itemBuilder: (context, index) {
              final user = _users[index];
              return ListTile(
                title: Text(user.name),
                subtitle: Text('${user.email} (${user.role})'),
              );
            },
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }
}