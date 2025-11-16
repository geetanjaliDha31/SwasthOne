import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/services/api.dart';
import 'package:swasthone/models/get_dashboard_details.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: FutureBuilder<GetDashboardDetails?>(
        future: Api.getDashboardDetails(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(
              color: primaryColor,
            ));
          }
          if (!snapshot.hasData || snapshot.data?.data == null) {
            return const Center(child: Text('Failed to load dashboard data.'));
          }
          final data = snapshot.data!.data!;
          final overview = data.overview;
          final topDiseases = data.topDiseases ?? [];
          final stateDistribution = data.stateDistribution ?? [];
          final trendData = data.trendData ?? [];
          final reportTypes = data.reportTypes ?? [];
          final channels = data.channels ?? [];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Statistic Cards Row 1
                Row(
                  children: [
                    _statCard('${overview?.totalReports ?? "-"}',
                        'Total Reports', Icons.fact_check),
                    const SizedBox(width: 6),
                    _statCard('${overview?.activeAlerts ?? "-"}',
                        'Active Alerts', Icons.warning_amber),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _statCard('${overview?.totalAffected ?? "-"}',
                        'Total Affected', Icons.groups),
                    const SizedBox(width: 6),
                    _statCard('${overview?.totalDeaths ?? "-"}', 'Total Deaths',
                        Icons.cancel),
                  ],
                ),
                const SizedBox(height: 18),
                // Alert Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.red[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.shade300),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.priority_high, color: Colors.red.shade400),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Critical Alerts: ${overview?.criticalAlerts ?? "-"}  •  ${overview?.percentChange ?? ""}% change this week.',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Top Diseases
                if (topDiseases.isNotEmpty) ...[
                  const Text('Top Diseases',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Column(
                    children: topDiseases
                        .map((d) => ListTile(
                              leading: CircleAvatar(
                                  child: Icon(Icons.bug_report,
                                      color: Colors.white),
                                  backgroundColor: primaryColor),
                              title: Text('${d.name ?? "-"}'),
                              subtitle: Text(
                                  'Cases: ${d.cases ?? "-"}, Affected: ${d.affected ?? "-"}'),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 18),
                ],

                // State Distribution
                if (stateDistribution.isNotEmpty) ...[
                  const Text('State Distribution',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Column(
                    children: stateDistribution
                        .map((s) => ListTile(
                              leading: CircleAvatar(
                                  child: Icon(Icons.map, color: Colors.white),
                                  backgroundColor: Colors.blueGrey),
                              title: Text('${s.state ?? "-"}'),
                              subtitle: Text(
                                  'Cases: ${s.cases ?? "-"}  •  High Risk: ${s.highRisk ?? "-"}'),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 18),
                ],

                // Report Types
                if (reportTypes.isNotEmpty) ...[
                  const Text('Report Types',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Wrap(
                    spacing: 8,
                    children: reportTypes
                        .map((r) => Chip(
                            label: Text('${r.type ?? "-"}: ${r.count ?? "-"}'),
                            backgroundColor: backgroundColor2))
                        .toList(),
                  ),
                  const SizedBox(height: 18),
                ],

                // Channels
                if (channels.isNotEmpty) ...[
                  const Text('Channels',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Wrap(
                    spacing: 8,
                    children: channels
                        .map((c) => Chip(
                              label: Text(
                                  '${c.channel ?? "-"}: ${c.count ?? "-"}'),
                              backgroundColor: backgroundColor2,
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 18),
                ],

                // Trend Graph (simple numbers for now)
                if (trendData.isNotEmpty) ...[
                  const Text('Recent Trends',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Column(
                    children: trendData
                        .map((t) => ListTile(
                              leading:
                                  Icon(Icons.timeline, color: primaryColor),
                              title: Text(t.date ?? "-"),
                              subtitle: Text('Reports: ${t.count ?? "-"}'),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 18),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _statCard(String number, String label, IconData icon) {
    return Expanded(
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
          child: Row(
            children: [
              Icon(icon, color: primaryColor, size: 30),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(number,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  Text(label, style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
