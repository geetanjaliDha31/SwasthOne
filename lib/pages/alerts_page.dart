// ignore_for_file: unused_import, sort_child_properties_last, prefer_const_constructors, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:intl/intl.dart';
import 'package:swasthone/services/api.dart';
import 'package:swasthone/models/get_alerts.dart';

class AlertsPage extends StatefulWidget {
  const AlertsPage({super.key});
  @override
  State<AlertsPage> createState() => _AlertsPageState();
}

class _AlertsPageState extends State<AlertsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Alerts',
          style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: FutureBuilder<GetAlerts?>(
        future: Api.getAlerts(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(
              color: primaryColor,
            ));
          }
          if (!snap.hasData || snap.data?.data == null) {
            return const Center(child: Text('No alerts found.'));
          }
          final alerts = snap.data!.data!;
          if (alerts.isEmpty) {
            return const Center(child: Text('No active alerts.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: alerts.length,
            itemBuilder: (context, idx) {
              final alert = alerts[idx];
              final area = alert.affectedAreas?.isNotEmpty == true
                  ? alert.affectedAreas!.first
                  : null;
              final color = _riskColor(alert.riskLevel);
              // Format date
              String alertDate = '';
              if (alert.createdAt != null) {
                try {
                  alertDate = DateFormat('MMM d')
                      .format(DateTime.parse(alert.createdAt!));
                } catch (_) {}
              }
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  leading: Icon(Icons.priority_high, color: color, size: 32),
                  title: Text('${alert.riskLevel ?? "Unknown"} Alert',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, color: color)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(alert.title ?? '',
                          style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 2),
                      Text(alert.description ?? '',
                          style: TextStyle(fontSize: 13)),
                      if (area != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            'Area: ${area.district ?? area.state ?? "Unknown"}  •  Cases: ${area.casesCount ?? "-"}',
                            style:
                                TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                        ),
                    ],
                  ),
                  trailing: Text(alertDate,
                      style: TextStyle(color: color, fontSize: 13)),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateAlertDialog(context),
        backgroundColor: secondaryColor,
        child: const Icon(
          Icons.add_alert,
          color: Colors.white,
        ),
        tooltip: "Create Alert",
      ),
    );
  }

  Color _riskColor(String? riskLevel) {
    switch ((riskLevel ?? '').toLowerCase()) {
      case 'critical':
        return Colors.red.shade400;
      case 'high':
        return Colors.orange;
      case 'medium':
        return Colors.amber;
      case 'low':
        return Colors.green;
      default:
        return Colors.blueGrey;
    }
  }

  void _showCreateAlertDialog(BuildContext context) {
    String title = "";
    String description = "";
    String riskLevel = "Critical";
    String disease = "";
    String district = "";

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text("Create New Alert"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(labelText: "Title *"),
                onChanged: (v) => title = v,
              ),
              TextField(
                decoration: const InputDecoration(labelText: "Description"),
                onChanged: (v) => description = v,
                minLines: 1,
                maxLines: 4,
              ),
              TextField(
                decoration:
                    const InputDecoration(labelText: "Related Disease *"),
                onChanged: (v) => disease = v,
              ),
              TextField(
                decoration: const InputDecoration(labelText: "District"),
                onChanged: (v) => district = v,
              ),
              DropdownButtonFormField<String>(
                value: riskLevel,
                items: ["Critical", "High", "Medium", "Low"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => riskLevel = v ?? "Critical",
                decoration: const InputDecoration(labelText: "Risk Level"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (title.trim().isEmpty || disease.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Title and Disease are required.")));
                return;
              }
              Navigator.pop(ctx); // Close dialog
              final alertBody = {
                "title": title,
                "description": description,
                "riskLevel": riskLevel,
                "relatedDisease": disease,
                "affectedAreas": [
                  {
                    "district": district.isNotEmpty ? district : "Unknown",
                    "casesCount": 0
                  }
                ],
                "alertType": "Manual",
                "isActive": true,
                // add more fields as your backend needs
              };
              try {
                final resp = await Api.createAlert(alertBody);
                if (resp.statusCode == 200 || resp.statusCode == 201) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Alert created!")));
                  setState(() {});
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: ${resp.body}")));
                }
              } catch (e) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text('Failed: $e')));
              }
            },
            child: const Text("Create"),
          ),
        ],
      ),
    );
  }
}
