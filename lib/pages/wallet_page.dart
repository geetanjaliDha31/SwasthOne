// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:swasthone/constants/colors.dart';

class VerifiedDoctorHomePage extends StatelessWidget {
  const VerifiedDoctorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 22),
            Card(
              color: Colors.green[50],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18)),
              elevation: 2,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: secondaryColor,
                  child: Icon(Icons.verified, color: Colors.white),
                ),
                title: Text("Dr. Demo User"),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Status: VERIFIED",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 36, 151, 40),
                            fontWeight: FontWeight.bold)),
                    Text("Type: DOCTOR REGISTRATION"),
                    Text("Reg. No: ABC12345 | Council: Demo Council"),
                  ],
                ),
                // trailing: Icon(Icons.lock, color: Colors.blue),
              ),
            ),
            Spacer(),
            // ElevatedButton(
            //   onPressed: () { /* add more credentials */ },
            //   child: Text('+ Add Other Credentials'),
            // )
          ],
        ),
      ),
    );
  }
}
