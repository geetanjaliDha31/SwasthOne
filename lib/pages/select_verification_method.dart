// ignore_for_file: prefer_const_constructors, sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/pages/consent_page.dart';

class SelectCredentialIssuerPage extends StatelessWidget {
  const SelectCredentialIssuerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final headlineStyle = GoogleFonts.playfairDisplay(
      fontWeight: FontWeight.w800,
      color: Colors.white,
      fontSize: 20,
      letterSpacing: 0.5,
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: secondaryColor,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text('Add Your Credential', style: headlineStyle),
      ),
      drawer: AppDrawer(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const SizedBox(height: 10),
              // Text('Identity Credential ',
              //     style:
              //         const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 18),
              SvgPicture.asset('assets/verify.svg'),
              InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DoctorVerificationConsentPage(),
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  height: 65,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "   Continue with DigiLocker",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w600),
                      ),
                      Image.asset(
                        "assets/digilocker.png",
                        height: 60,
                        width: 60,
                      ),
                    ],
                  ),
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.black.withOpacity(0.3),
                      width: 1.3,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // ElevatedButton.icon(
              //   icon: Icon(Icons.badge_outlined),
              //   label: const Text('Continue with Direct Medical Council'),
              //   style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
              //   onPressed: () {
              //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Demo only')));
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
