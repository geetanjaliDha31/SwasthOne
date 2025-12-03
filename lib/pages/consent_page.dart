// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/pages/verification_input.dart';

class DoctorVerificationConsentPage extends StatelessWidget {
  const DoctorVerificationConsentPage({super.key});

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
        title: Text('Credential Consent', style: headlineStyle),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Card(
            margin: EdgeInsets.all(6),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(19),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("User Consent - Verifiable Doctor Credential Creation",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                  const SizedBox(height: 12),
                  Text(
                      "I, Dr. Demo User, confirm that I am a registered medical practitioner and provide consent for Digi Yatra Foundation to obtain and verify my Doctor Registration details from DigiLocker to create a Verified Doctor Credential."),
                  const SizedBox(height: 11),
                  Text("Data Consumer: SwasthOne Foundation",
                      style: TextStyle(fontWeight: FontWeight.w500)),
                  Text(
                      "Data: Name, Gender, Registration Number, Medical Council, Expiry Date, Facial Image"),
                  const SizedBox(height: 10),
                  Text(
                      "Purpose: For matching Doctor Registration Document and face image to verify identity."),
                  Text(
                      "Duration: Credential will be saved locally until deleted or app is uninstalled. No data will be stored centrally."),
                  const SizedBox(height: 17),
                  Row(
                    children: [
                      Checkbox(
                        value: true,
                        onChanged: (v) {},
                        fillColor:
                            MaterialStateProperty.all<Color>(secondaryColor),
                      ),
                      Text("I agree to the privacy policy."),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(color: Colors.black),
                          )),
                      SizedBox(
                        width: 18,
                      ),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(10)),
                              shadowColor: Colors.black,
                              backgroundColor: secondaryColor),
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const DoctorVerificationInputPage()));
                          },
                          child: const Text(
                            "Agree",
                            style: TextStyle(color: Colors.white),
                          )),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
