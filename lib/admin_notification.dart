// File: lib/admin_notification.dart
import 'package:flutter/material.dart';

class AdminNotificationScreen extends StatefulWidget {
  const AdminNotificationScreen({super.key});

  @override
  State<AdminNotificationScreen> createState() => _AdminNotificationScreenState();
}

class _AdminNotificationScreenState extends State<AdminNotificationScreen> {
  List<Map<String, dynamic>> _notifications = [
    {'id': 1, 'text': "User A uploaded a new document"},
    {'id': 2, 'text': "User B requested approval"},
    {'id': 3, 'text': "New user registered successfully"},
  ];

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _notificationController = TextEditingController();
  String _searchQuery = "";

  bool _selectionMode = false;
  final Set<int> _selectedIds = {};
  int _nextId = 4;

  void _addNotification(String message) {
    if (message.isNotEmpty) {
      setState(() {
        _notifications.insert(0, {'id': _nextId++, 'text': message});
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Notification sent successfully!")),
      );
    }
  }

  void _showAddNotificationDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text("Add Notification"),
          content: TextField(
            controller: _notificationController,
            decoration: const InputDecoration(
              hintText: "Write your notification...",
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _notificationController.clear();
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD400),
              ),
              onPressed: () {
                if (_notificationController.text.isNotEmpty) {
                  _addNotification(_notificationController.text);
                  Navigator.pop(context);
                  _notificationController.clear();
                }
              },
              child: const Text(
                "Send",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  void _enterSelectionMode(int id, {bool select = true}) {
    setState(() {
      _selectionMode = true;
      if (select) _selectedIds.add(id);
      else _selectedIds.remove(id);
    });
  }

  void _toggleSelect(int id) {
    setState(() {
      if (_selectedIds.contains(id)) _selectedIds.remove(id);
      else _selectedIds.add(id);
      if (_selectedIds.isEmpty) _selectionMode = false;
    });
  }

  void _cancelSelectionMode() {
    setState(() {
      _selectionMode = false;
      _selectedIds.clear();
    });
  }

  Future<void> _confirmDeleteSelected() async {
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No notifications selected.')));
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete selected notifications?'),
        content: Text('Are you sure you want to delete ${_selectedIds.length} notification(s)?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        _notifications.removeWhere((n) => _selectedIds.contains(n['id']));
        _selectedIds.clear();
        _selectionMode = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selected notifications deleted.')));
    }
  }

  void _confirmDeleteSingle(int id) {
    final item = _notifications.firstWhere((n) => n['id'] == id, orElse: () => {});
    final text = item.isEmpty ? '' : item['text'] as String;
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Notification'),
        content: Text('Delete this notification?\n\n"$text"'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    ).then((confirmed) {
      if (confirmed == true) {
        setState(() {
          _notifications.removeWhere((n) => n['id'] == id);
          _selectedIds.remove(id);
          if (_selectedIds.isEmpty) _selectionMode = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Notification deleted.')));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _notifications
        .where((n) => (n['text'] as String).toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFD400),
        title: _selectionMode
            ? Text('${_selectedIds.length} selected', style: const TextStyle(color: Colors.black))
            : const Text("Admin Notifications", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        actions: _selectionMode
            ? [
          IconButton(
            tooltip: 'Delete selected',
            onPressed: _confirmDeleteSelected,
            icon: const Icon(Icons.delete, color: Colors.black),
          ),
          IconButton(
            tooltip: 'Cancel selection',
            onPressed: _cancelSelectionMode,
            icon: const Icon(Icons.close, color: Colors.black),
          ),
        ]
            : null,
      ),
      body: Column(
        children: [
          // Search Bar at Top
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.black),
                hintText: "Search notifications...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Notifications List
          Expanded(
            child: filtered.isEmpty
                ? const Center(
              child: Text(
                "No notifications found.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                final id = item['id'] as int;
                final text = item['text'] as String;
                final selected = _selectedIds.contains(id);

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: _selectionMode
                        ? Checkbox(
                      value: selected,
                      onChanged: (_) => _toggleSelect(id),
                    )
                        : const Icon(Icons.notifications_active, color: Colors.black),
                    title: Text(text, style: const TextStyle(fontSize: 16)),
                    onLongPress: () => _enterSelectionMode(id, select: true),
                    onTap: () {
                      if (_selectionMode) {
                        _toggleSelect(id);
                      } else {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Notification'),
                            content: Text(text),
                            actions: [
                              TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(ctx).pop();
                                  _confirmDeleteSingle(id);
                                },
                                child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // 🟡 Add Notification Button (no “+” icon)
      floatingActionButton: _selectionMode
          ? FloatingActionButton.extended(
        backgroundColor: Colors.redAccent,
        label: const Text('Delete Selected', style: TextStyle(color: Colors.white)),
        onPressed: _confirmDeleteSelected,
      )
          : FloatingActionButton.extended(
        backgroundColor: const Color(0xFFFFD400),
        label: const Text("Add Notification", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        onPressed: _showAddNotificationDialog,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _notificationController.dispose();
    super.dispose();
  }
}
