import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/services/api.dart';
import 'package:swasthone/models/get_all_reports.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Submitted Reports',
          style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: FutureBuilder<GetAllReports?>(
        future: Api.getAllReports(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(
              color: primaryColor,
            ));
          }
          if (!snap.hasData ||
              snap.data?.data == null ||
              snap.data!.data!.isEmpty) {
            return const Center(child: Text('No reports found.'));
          }
          final reports = snap.data!.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: reports.length,
            itemBuilder: (context, idx) {
              final rep = reports[idx];
              String disease = rep.diseaseDetails?.diseaseName ?? "-";
              String loc = rep.location?.district ?? "-";
              String sev = rep.severity ?? "-";
              String date = "-";
              if (rep.createdAt != null) {
                try {
                  date = DateFormat('yyyy-MM-dd')
                      .format(DateTime.parse(rep.createdAt!));
                } catch (_) {}
              }
              int caseCount = rep.caseDetails?.affectedCount ?? 0;
              return _reportTile(disease, sev, loc, date, caseCount);
            },
          );
        },
      ),
    );
  }

  Widget _reportTile(String ds, String sev, String loc, String dt, int count) {
    Color vcol;
    if (sev.toLowerCase() == 'critical')
      vcol = Colors.red;
    else if (sev.toLowerCase() == 'high')
      vcol = Colors.orange;
    else if (sev.toLowerCase() == 'medium')
      vcol = Colors.amber;
    else
      vcol = Colors.green;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 7),
      child: ListTile(
        leading: Icon(Icons.assignment, color: vcol),
        title: Text('$ds - $loc'),
        subtitle: Text('Severity: $sev • Cases: $count\n$dt'),
      ),
    );
  }
}
