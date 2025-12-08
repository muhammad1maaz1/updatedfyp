// File: lib/admin_screen.dart
import 'package:flutter/material.dart';
import 'admin_overview.dart';
import 'admin_sign_database.dart';
import 'admin_user_management.dart';
import 'admin_notification.dart'; // Notification screen

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  static const Color brandYellow = Color(0xFFFFD400);
  // Use the same background color as login screen (white)
  static const Color screenBg = Colors.white;

  Widget _topBar() {
    return Container(
      color: brandYellow,
      padding: const EdgeInsets.fromLTRB(14, 30, 14, 13),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.15),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 28),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined,
                color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _greetingSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // text column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Good morning',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Text(
                  'Admin 👋',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10),
                Text(
                  "Let's manage connections today!",
                  style: TextStyle(fontSize: 13, color: Colors.black54),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Bee image: placed so it blends with the top bar
          // Container color set to brandYellow so the box won't look separate
          Transform.translate(
            offset: const Offset(0, -28), // lift the bee more into the top bar
            child: Container(
              width: 86,
              height: 86,
              margin: const EdgeInsets.only(left: 12),
              decoration: BoxDecoration(
                color: brandYellow, // match the topBar so the bee blends
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              // Use ClipRRect to keep the rounded shape, remove extra white padding.
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/images/bee_login.png',
                    fit: BoxFit.contain,
                    // If the PNG has transparency, it will appear without a white box.
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionItem(
      String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w700,
                    fontSize: 15),
              ),
            ),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }

  // Navigation functions
  void _openOverview() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminOverview()),
    );
  }

  void _openSignDatabase() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminSignDatabase()),
    );
  }

  void _openUserManagement() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminUserManagement()),
    );
  }

  void _openNotificationManagement() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AdminNotificationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBg, // same page background
      body: Column(
        children: [
          _topBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _greetingSection(),
                  const SizedBox(height: 60),
                  _sectionItem(
                      'Overview', Icons.dashboard, brandYellow, _openOverview),
                  _sectionItem('Sign Database', Icons.storage, Colors.blueAccent,
                      _openSignDatabase),
                  _sectionItem('User', Icons.person, Colors.green,
                      _openUserManagement),
                  _sectionItem('Notification', Icons.notifications,
                      Colors.orange, _openNotificationManagement),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
