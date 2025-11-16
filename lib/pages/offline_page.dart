// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';

class OfflinePage extends StatefulWidget {
  const OfflinePage({super.key});

  @override
  State<OfflinePage> createState() => _OfflinePageState();
}

class _OfflinePageState extends State<OfflinePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Offline Page',
          style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(children: [
            Icon(Icons.cloud_upload, color: primaryColor),
            const SizedBox(width: 8),
            const Text('Offline/Queued Reports',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ]),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.hourglass_bottom, color: Colors.orange),
              title: const Text('Dengue, Nanded'),
              subtitle: const Text('14 cases, not synced yet'),
              trailing: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.sync,
                  size: 22,
                  color: Colors.white,
                ),
                label: const Text(
                  'Retry Sync',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
