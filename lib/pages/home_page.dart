// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:swasthone/constants/app_session.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/pages/alerts_page.dart';
import 'package:swasthone/pages/analytics_page.dart';
import 'package:swasthone/pages/report_page.dart';
import 'package:swasthone/pages/select_verification_method.dart';
import 'package:swasthone/pages/voice_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _current = 0;
  bool isVerified = false;
  String registrationNo = '';
  String councilName = '';

  final List<Map<String, dynamic>> sliderCards = [
    {
      "title": "Fast Reporting",
      "subtitle": "Log new disease cases simply and quickly.",
      "icon": Icons.flash_on_rounded,
      "color": Color(0xFFE3F2FD)
    },
    {
      "title": "Actionable Analytics",
      "subtitle": "Visualize health trends across every region.",
      "icon": Icons.show_chart_rounded,
      "color": Color(0xFFFFF3E0),
    },
    {
      "title": "Timely Alerts",
      "subtitle": "Receive outbreak notifications at once.",
      "icon": Icons.notifications_active_rounded,
      "color": Color(0xFFE8F5E9),
    },
    {
      "title": "Voice Reporting",
      "subtitle": "Submit accurate reports using your voice.",
      "icon": Icons.mic_rounded,
      "color": Color(0xFFF0EBFE),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final headlineStyle = GoogleFonts.playfairDisplay(
      fontWeight: FontWeight.w800,
      color: Colors.white,
      fontSize: 20,
      letterSpacing: 0.5,
    );
    final session = AppSession.instance;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: secondaryColor,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text('SwasthOne', style: headlineStyle),
      ),
      drawer: AppDrawer(context),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        children: [
          const SizedBox(height: 12),
          CarouselSlider(
            items:
                sliderCards.map((card) => _carouselFeatureCard(card)).toList(),
            options: CarouselOptions(
              height: 215,
              enlargeCenterPage: true,
              autoPlay: true,
              autoPlayCurve: Curves.easeInOut,
              autoPlayInterval: const Duration(seconds: 4),
              viewportFraction: 0.92,
              onPageChanged: (i, _) => setState(() => _current = i),
            ),
          ),
          const SizedBox(height: 9),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              sliderCards.length,
              (i) {
                final isActive = _current == i;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 22 : 7,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? primaryColor : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                                color: primaryColor.withOpacity(.15),
                                blurRadius: 5,
                                offset: Offset(0, 1))
                          ]
                        : [],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Action grid
          Row(children: [
            Expanded(
              child: _action3DCard(
                icon: Icons.add_box_rounded,
                label: "New Report",
                color: primaryColor,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ReportPage())),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _action3DCard(
                icon: Icons.analytics_rounded,
                label: "Analytics",
                color: Colors.blue.shade400,
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AnalyticsPage())),
              ),
            ),
          ]),
          Row(
            children: [
              Expanded(
                child: _action3DCard(
                  icon: Icons.mic,
                  label: "Voice",
                  color: secondaryColor,
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const VoiceReportPage())),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _action3DCard(
                  icon: Icons.warning_rounded,
                  label: "Alerts",
                  color: Colors.redAccent,
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const AlertsPage())),
                ),
              ),
            ],
          ),

          // Verification Card or Verified Card
          // const SizedBox(height: 10),
          session.isVerified
              ? Card(
                  color: Colors.green[50],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18)),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.verified, color: Colors.white)),
                    title: Text("Dr. Demo User"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Status: VERIFIED",
                            style: TextStyle(
                                color: Color.fromARGB(255, 36, 151, 40),
                                fontWeight: FontWeight.bold)),
                        Text("Type: DOCTOR REGISTRATION"),
                        Text(
                            "Reg. No: ${session.registrationNo} | Council: ${session.councilName}"),
                      ],
                    ),
                  ),
                )
              : _action3DCard(
                  icon: Icons.verified_rounded,
                  label: "Verify Yourself",
                  color: Colors.deepPurple,
                  onTap: () async {
                    await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => SelectCredentialIssuerPage()));
                    // Always call setState after navigation to update UI
                    setState(() {});
                  },
                ),
          SizedBox(
            height: 12,
          ),
          // Welcome & Info card, greeting card etc (if you want)
          Card(
            color: Colors.white,
            elevation: 8,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
            margin: const EdgeInsets.only(bottom: 18),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 29,
                    backgroundColor: backgroundColor2,
                    child: Icon(
                      _greetingIcon(),
                      color: primaryColor,
                      size: 33,
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _dynamicGreeting(),
                          style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.bold,
                              color: secondaryColor,
                              fontSize: 15.5),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Thanks for being part of the Swasth One movement. Every action you take inspires healthier communities.",
                          style: TextStyle(
                              // color: Colors.grey[800],
                              fontSize: 13.2,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _carouselFeatureCard(Map<String, dynamic> card) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 290),
        padding:
            const EdgeInsets.only(top: 24, left: 26, right: 13, bottom: 17),
        decoration: BoxDecoration(
          color: card['color'] as Color,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
                color: (card['color'] as Color).withOpacity(.14),
                blurRadius: 40,
                spreadRadius: 3,
                offset: Offset(0, 7))
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.white,
              child: Icon(card['icon'] as IconData,
                  size: 41, color: secondaryColor),
            ),
            const SizedBox(width: 26),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card['title']!,
                    maxLines: 2,
                    style: GoogleFonts.montserrat(
                      color: secondaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      height: 1.15,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    card['subtitle']!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                        fontSize: 14.4,
                        height: 1.23),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _action3DCard({
    required IconData icon,
    required String label,
    required Color color,
    required void Function() onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(17),
            boxShadow: [
              BoxShadow(
                color: Colors.grey[350]!,
                offset: Offset(0, 1),
              ),
              BoxShadow(
                color: Colors.grey[350]!,
                spreadRadius: -3,
                offset: Offset(0, 6),
              ),
            ],
          ),
          height: 86,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 8),
              Text(label,
                  style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: secondaryColor)),
            ],
          ),
        ),
      ),
    );
  }

  String _dynamicGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 5) return "Working late? Stay healthy!";
    if (hour < 12) return "Good Morning!";
    if (hour < 17) return "Good Afternoon!";
    if (hour < 21) return "Good Evening!";
    return "Rest well, Health Hero!";
  }

  IconData _greetingIcon() {
    final hour = DateTime.now().hour;
    if (hour < 5) return Icons.nightlight_round;
    if (hour < 12) return Icons.wb_sunny;
    if (hour < 17) return Icons.cloud_queue;
    if (hour < 21) return Icons.wb_twilight;
    return Icons.star;
  }
}
