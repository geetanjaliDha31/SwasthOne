// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/app_session.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/toast.dart';
import 'dart:math';

import 'package:swasthone/pages/home_page.dart';

class DoctorVerificationInputPage extends StatefulWidget {
  const DoctorVerificationInputPage({super.key});

  @override
  State<DoctorVerificationInputPage> createState() =>
      _DoctorVerificationInputPageState();
}

class _DoctorVerificationInputPageState
    extends State<DoctorVerificationInputPage> {
  String _captchaText = "";

  String generateCaptchaText([int length = 6]) {
    const chars = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
    final rand = Random();
    return List.generate(length, (index) => chars[rand.nextInt(chars.length)])
        .join();
  }

  final regController = TextEditingController();
  final councilController = TextEditingController();
  final captchaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _captchaText = generateCaptchaText();
  }

  void verifyAndContinue() {
    if (regController.text.trim().isEmpty ||
        councilController.text.trim().isEmpty ||
        captchaController.text.trim().isEmpty) {
      showToast(context, "Please fill all fields before proceeding.", 3);
      return;
    }
    if (captchaController.text.trim().toUpperCase() != _captchaText) {
      showToast(context, "Incorrect captcha entered. Please try again.", 3);
      setState(() {
        _captchaText = generateCaptchaText();
        captchaController.clear();
      });
      return;
    }
    // Set session values (this lasts till app is closed)
    AppSession.instance.isVerified = true;
    AppSession.instance.registrationNo = regController.text.trim();
    AppSession.instance.councilName = councilController.text.trim();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => HomePage()),
      (route) => false,
    );
  }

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
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: secondaryColor,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text('Verification Details', style: headlineStyle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Enter Registration Details',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 19,
                  color: primaryColor),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            TextField(
              controller: regController,
              decoration: InputDecoration(
                labelText: "Doctor Registration Number",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge_outlined),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: councilController,
              decoration: InputDecoration(
                labelText: "Medical Council Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.account_balance),
              ),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                // Captcha Visual (stylized)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 105,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey[350],
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.grey[500]!),
                      ),
                    ),
                    Text(
                      _captchaText,
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'Courier',
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3,
                        color: Colors.indigo[800],
                        shadows: [
                          Shadow(
                              color: Colors.black12,
                              offset: Offset(1, 1),
                              blurRadius: 1),
                        ],
                      ),
                    ),
                    // Optionally overlay random "lines"
                    Positioned(
                      left: 8,
                      top: 8,
                      child: Container(
                        width: 84,
                        height: 1.5,
                        color: Colors.blue[100],
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 6,
                      child: Container(
                        width: 70,
                        height: 1,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 14),
                Expanded(
                  child: TextField(
                    textCapitalization: TextCapitalization.characters,
                    cursorColor: primaryColor,
                    controller: captchaController,
                    decoration: InputDecoration(
                      labelText: "Enter Captcha",
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.refresh, color: secondaryColor),
                  tooltip: "Refresh Captcha",
                  onPressed: () {
                    setState(() {
                      _captchaText = generateCaptchaText();
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  textStyle: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                onPressed: verifyAndContinue,
                child: const Text('Verify & Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
