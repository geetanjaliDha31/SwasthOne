import 'package:flutter/material.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/pages/alerts_page.dart';
import 'package:swasthone/pages/analytics_page.dart';
import 'package:swasthone/pages/dashboard_page.dart';
import 'package:swasthone/pages/filter_page.dart';
import 'package:swasthone/pages/history_page.dart';
import 'package:swasthone/pages/home_page.dart';
import 'package:swasthone/pages/profile_page.dart';
import 'package:swasthone/pages/report_page.dart';
import 'package:swasthone/pages/select_verification_method.dart';
import 'package:swasthone/pages/voice_page.dart';
// ... Import other pages as needed

void main() => runApp(const SwasthyaOne());

class SwasthyaOne extends StatelessWidget {
  const SwasthyaOne({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SwasthOne',
      theme: ThemeData(
        primaryColor: Colors.teal,
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Montserrat',
        appBarTheme: const AppBarTheme(
          backgroundColor: secondaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/home',
      routes: {
        '/home': (_) => const HomePage(),
        '/dashboard': (_) => const DashboardPage(),
        '/create-report': (_) => const ReportPage(),
        '/voice-report': (_) => const VoiceReportPage(),
        '/alerts': (_) => const AlertsPage(),
        '/analytics': (_) => const AnalyticsPage(),
        '/filter-reports': (_) => const FilterPage(),
        '/history': (_) => const HistoryPage(),
        '/profile': (_) => const ProfilePage(),
        '/verify': (_) => const SelectCredentialIssuerPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

//    'Alerts',
//     'Trends & Analytics',
//     'Filter Reports',
//     'My Submitted Reports ',
//     'Profile',
