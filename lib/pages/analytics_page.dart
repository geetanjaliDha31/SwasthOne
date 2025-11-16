import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/services/api.dart';
import 'package:swasthone/models/get_trends_and_analytics.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Trends & Analytics',
          style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: FutureBuilder<GetTrendsAndAnalytics?>(
        future: Api.getTrendsAndAnalytics(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(
              color: primaryColor,
            ));
          }
          if (!snap.hasData || snap.data?.data == null) {
            return const Center(child: Text('Failed to load trends data.'));
          }
          final trends = snap.data!.data!;
          // Sort by totalCases descending for display
          trends.sort((a, b) => (b.totalCases ?? 0).compareTo(a.totalCases ?? 0));
          final int maxCases = trends.isNotEmpty
              ? (trends.map((e) => e.totalCases ?? 0).reduce((a, b) => a > b ? a : b))
              : 1;
          // Calculate global case fatality rate (optional)
          int totalCases = 0;
          int totalDeaths = 0;
          for (var d in trends) {
            totalCases += d.timeline?.fold(0, (sum, t) => sum! + (t.cases ?? 0)) ?? 0;
            totalDeaths += d.timeline?.fold(0, (sum, t) => sum! + (t.deaths ?? 0)) ?? 0;
          }
          double cfr = totalCases > 0 ? (100 * totalDeaths / totalCases) : 0;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Top Diseases (by Cases)',
                    style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ...trends.map((d) => _bar(
                  context,
                  d.id ?? '-',
                  d.totalCases ?? 0,
                  _colorForDisease(d.id),
                  screenWidth,
                  maxCases,
                )),
                const SizedBox(height: 22),
                Text('Case Fatality Rate (CFR): ${cfr.toStringAsFixed(1)}%',
                    style: const TextStyle(color: textColor, fontWeight: FontWeight.w500)),
                const SizedBox(height: 22),
                const Text('Recent Timeline (last 7 days by disease)',
                    style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ...trends.where((d) => (d.timeline?.isNotEmpty ?? false)).map((d) =>
                  _diseaseTimeline(d.id ?? '', d.timeline ?? []),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _bar(BuildContext context, String disease, int count, Color color,
      double screenWidth, int maxCases) {
    final double maxBarWidth = screenWidth * 0.55;
    final double barWidth = maxCases == 0 ? 0 : (count / maxCases) * maxBarWidth;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
              width: 94,
              child: Text(
                disease,
                style: const TextStyle(fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              )),
          SizedBox(
            width: maxBarWidth,
            child: Stack(
              children: [
                Container(
                  height: 15,
                  width: barWidth,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                Container(
                  height: 15,
                  width: maxBarWidth,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text('$count'),
        ],
      ),
    );
  }

  Color _colorForDisease(String? name) {
    switch ((name ?? '').toLowerCase()) {
      case 'dengue': return Colors.redAccent;
      case 'malaria': return Colors.orangeAccent;
      case 'covid-19':
      case 'covid': return Colors.blueAccent;
      case 'cholera': return Colors.green;
      case 'rabies': return Colors.brown;
      case 'bird flu': return Colors.purple;
      default: return Colors.grey;
    }
  }

  Widget _diseaseTimeline(String disease, List<Timeline> timeline) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: backgroundColor2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(disease, style: const TextStyle(fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 5),
            ...timeline.take(7).map((t) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(t.date ?? '', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                  Text('Cases: ${t.cases ?? 0}', style: const TextStyle(fontSize: 12)),
                  Text('Deaths: ${t.deaths ?? 0}', style: const TextStyle(fontSize: 12)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
