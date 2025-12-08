// File: admin_overview.dart
import 'package:flutter/material.dart';

class AdminOverview extends StatelessWidget {
  const AdminOverview({super.key});

  static const Color brandYellow = Color(0xFFFFD400);

  // Centered Recent Activity Header (moved slightly up)
  Widget _recentActivityHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(18, 8, 18, 10), // reduced top padding
      child: Center(
        child: Text(
          'Recent Activity',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  Widget _activityCard({
    required Color backgroundTint,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundTint,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: brandYellow),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Overview'),
        backgroundColor: brandYellow,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24, top: 4), // slightly less top space
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Moved slightly up
            _recentActivityHeader(),
            const SizedBox(height: 8), // little space below the header

            // Activity cards (kept in same position)
            _activityCard(
              backgroundTint: Colors.green.shade50,
              icon: Icons.check_box,
              title: 'New sign "Goodbye" added',
              subtitle: 'By Admin • 2 hours ago',
            ),
            _activityCard(
              backgroundTint: Colors.blue.shade50,
              icon: Icons.person_add,
              title: '50 new users registered',
              subtitle: 'By System • 5 hours ago',
            ),
            _activityCard(
              backgroundTint: Colors.orange.shade50,
              icon: Icons.edit,
              title: 'Updated "Hello" animation',
              subtitle: 'By Admin • 1 day ago',
            ),
            _activityCard(
              backgroundTint: Colors.yellow.shade50,
              icon: Icons.notifications,
              title: 'Notification sent to 1.2k users',
              subtitle: 'By Admin • 5 hours ago',
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
