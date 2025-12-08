// File: lib/admin_user_management.dart
import 'package:flutter/material.dart';

class AdminUserManagement extends StatefulWidget {
  const AdminUserManagement({super.key});

  @override
  State<AdminUserManagement> createState() => _AdminUserManagementState();
}

class _AdminUserManagementState extends State<AdminUserManagement> {
  static const Color brandYellow = Color(0xFFFFD400);
  static const Color screenBg = Colors.white;

  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _allUsers = [
    {
      'id': 1,
      'name': 'Aisha Khan',
      'email': 'aisha.khan@example.com',
      'role': 'User',
      'status': 'Active'
    },
    {
      'id': 2,
      'name': 'Bilal Ahmed',
      'email': 'bilal.ahmed@example.com',
      'role': 'User',
      'status': 'Blocked'
    },
    {
      'id': 3,
      'name': 'Sara Ali',
      'email': 'sara.ali@example.com',
      'role': 'Moderator',
      'status': 'Active'
    },
    {
      'id': 4,
      'name': 'Omar Khan',
      'email': 'omar.khan@example.com',
      'role': 'User',
      'status': 'Active'
    },
    {
      'id': 5,
      'name': 'Zainab Noor',
      'email': 'zainab.noor@example.com',
      'role': 'User',
      'status': 'Active'
    },
  ];

  List<Map<String, dynamic>> _filtered = [];
  bool _selectionMode = false;
  final Set<int> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    _filtered = List.from(_allUsers);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final q = _searchController.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filtered = List.from(_allUsers);
      } else {
        _filtered = _allUsers.where((u) {
          return (u['name'] as String).toLowerCase().contains(q) ||
              (u['email'] as String).toLowerCase().contains(q) ||
              (u['role'] as String).toLowerCase().contains(q);
        }).toList();
      }
    });
  }

  void _toggleSelectionMode() {
    setState(() {
      _selectionMode = !_selectionMode;
      if (!_selectionMode) _selectedIds.clear();
    });
  }

  void _toggleUserSelect(int id, bool? v) {
    setState(() {
      if (v == true) _selectedIds.add(id);
      else _selectedIds.remove(id);
    });
  }

  Future<void> _deleteSelected() async {
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No users selected.')));
      return;
    }
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete selected users?'),
        content: Text('Delete ${_selectedIds.length} selected user(s)? This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        _allUsers.removeWhere((u) => _selectedIds.contains(u['id']));
        _filtered.removeWhere((u) => _selectedIds.contains(u['id']));
        _selectedIds.clear();
        _selectionMode = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selected users deleted.')));
    }
  }

  void _viewUser(Map<String, dynamic> user) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(user['name']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Email: ${user['email']}'),
            const SizedBox(height: 8),
            Text('Role: ${user['role']}'),
            const SizedBox(height: 8),
            Text('Status: ${user['status']}'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _toggleBlockUser(user);
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: user['status'] == 'Active' ? Colors.orange : Colors.green),
            child: Text(user['status'] == 'Active' ? 'Block' : 'Unblock'),
          ),
        ],
      ),
    );
  }

  void _toggleBlockUser(Map<String, dynamic> user) {
    setState(() {
      final idx = _allUsers.indexWhere((u) => u['id'] == user['id']);
      if (idx != -1) {
        _allUsers[idx]['status'] = (_allUsers[idx]['status'] == 'Active') ? 'Blocked' : 'Active';
      }
      _onSearchChanged(); // refresh filtered view
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${user['name']} status updated.')),
    );
  }

  // <-- FIX: return type is PreferredSizeWidget so it matches Scaffold.appBar
  PreferredSizeWidget _topBar() {
    return AppBar(
      backgroundColor: brandYellow,
      title: const Text('User Management', style: TextStyle(color: Colors.black)),
      foregroundColor: Colors.black,
      elevation: 2,
      iconTheme: const IconThemeData(color: Colors.black),
    );
  }

  Widget _actionRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          // Search field
          Expanded(
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0,2))],
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, size: 20, color: Colors.black54),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search users by name, email or role',
                        isDense: true,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        _onSearchChanged();
                      },
                      child: const Icon(Icons.close, size: 18, color: Colors.black45),
                    )
                ],
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Selection / delete buttons
          IconButton(
            onPressed: _toggleSelectionMode,
            tooltip: _selectionMode ? 'Cancel selection' : 'Select',
            icon: Icon(_selectionMode ? Icons.close : Icons.check_box_outlined),
          ),

          IconButton(
            onPressed: _selectedIds.isNotEmpty ? _deleteSelected : null,
            icon: const Icon(Icons.delete_outline),
            color: _selectedIds.isNotEmpty ? Colors.redAccent : Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _userCard(Map<String, dynamic> user) {
    final isSelected = _selectedIds.contains(user['id']);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1.5,
      child: ListTile(
        leading: _selectionMode
            ? Checkbox(
          value: isSelected,
          onChanged: (v) => _toggleUserSelect(user['id'] as int, v),
        )
            : CircleAvatar(
          backgroundColor: brandYellow,
          child: Text((user['name'] as String).substring(0,1)),
        ),
        title: Text(user['name'], style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text('${user['email']} • ${user['role']}'),
        trailing: Wrap(
          spacing: 8,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: user['status'] == 'Active' ? Colors.green.shade50 : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                user['status'],
                style: TextStyle(
                  color: user['status'] == 'Active' ? Colors.green.shade800 : Colors.black54,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              onPressed: () => _viewUser(user),
              icon: const Icon(Icons.visibility_outlined),
            ),
          ],
        ),
        onTap: () {
          if (_selectionMode) {
            _toggleUserSelect(user['id'] as int, !isSelected);
          } else {
            _viewUser(user);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _topBar(), // now correctly typed
      backgroundColor: screenBg,
      body: Column(
        children: [
          _actionRow(),
          if (_filtered.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.person_off, size: 48, color: Colors.black26),
                    SizedBox(height: 12),
                    Text('No users found', style: TextStyle(color: Colors.black54)),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  // placeholder for refresh logic
                  await Future.delayed(const Duration(milliseconds: 600));
                  setState(() {
                    // In real app, reload from API
                    _filtered = List.from(_allUsers);
                  });
                },
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 16),
                  itemCount: _filtered.length,
                  itemBuilder: (context, index) {
                    final user = _filtered[index];
                    return _userCard(user);
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
