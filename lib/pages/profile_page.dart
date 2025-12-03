// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: GoogleFonts.playfairDisplay(
              fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  leading: const CircleAvatar(
                      child: Icon(
                        Icons.person,
                        size: 20,
                        color: Colors.white,
                      ),
                      backgroundColor: Colors.teal),
                  title: const Text('Dr.Demo User'),
                  subtitle: const Text('Reporter, Maharashtra'),
                  trailing: IconButton(
                      icon: Icon(Icons.edit, color: primaryColor),
                      onPressed: () {}),
                ),
              ),
              const SizedBox(height: 30),
              // const Text('Notification Preferences'),
              // SwitchListTile(
              //   value: true,
              //   onChanged: (v) {},
              //   title: const Text('SMS Alerts'),
              // ),
              // SwitchListTile(
              //   value: false,
              //   onChanged: (v) {},
              //   title: const Text('Email Alerts'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
