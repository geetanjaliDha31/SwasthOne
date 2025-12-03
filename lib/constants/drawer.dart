// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/app_session.dart';
import 'package:swasthone/constants/colors.dart';

class AppDrawer extends StatelessWidget {
  final BuildContext context;
  const AppDrawer(this.context, {super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            DrawerHeader(
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
              decoration: BoxDecoration(
                color: secondaryColor,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.health_and_safety, color: primaryColor, size: 36),
                  Text(
                    'SwasthOne',
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Disease Surveillance & Reporting',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  SizedBox(height: 35),

                  // Full-width line
                  Container(
                    color: primaryColor,
                    height: 4,
                    width: double.infinity,
                  ),
                ],
              ),
            ),
            _drawerItem(Icons.home, 'Home', '/home'),
            _drawerItem(Icons.bar_chart, 'Dashboard', '/dashboard'),
            _drawerItem(Icons.edit, 'Create Report', '/create-report'),
            _drawerItem(Icons.mic, 'Voice Report', '/voice-report'),
            _drawerItem(Icons.analytics, 'Trends & Analytics', '/analytics'),
            _drawerItem(Icons.warning_amber, 'Alerts', '/alerts'),
            _drawerItem(Icons.filter_list, 'Filter Reports', '/filter-reports'),
            _drawerItem(Icons.history, 'My Reports History', '/history'),
            _drawerItem(Icons.person, 'Profile', '/profile'),
            AppSession.instance.isVerified
                ? _drawerItem(Icons.verified_rounded, 'Verified', '/home')
                : _drawerItem(Icons.verified_rounded, 'Verify', '/verify'),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String label, String route) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(label,
          style: const TextStyle(
              color: secondaryColor, fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context); // Close drawer
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
    );
  }
}
