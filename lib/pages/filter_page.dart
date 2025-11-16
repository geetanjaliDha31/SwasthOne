import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/services/api.dart';
import 'package:swasthone/models/get_all_reports.dart';
import 'package:intl/intl.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  final diseases = [
    'Rabies',
    'COVID-19',
    'Dengue',
    'Influenza',
    'Cholera',
    'Malaria'
  ];
  final severityList = ['Low', 'Medium', 'High', 'Critical'];
  final timeRanges = [
    'Last 7 Days',
    'Last 30 Days',
    'Last 90 Days',
    'All Time'
  ];

  String? selectedDisease;
  String? selectedSeverity;
  String? selectedTime;
  final TextEditingController _locationController = TextEditingController();

  List<Report>? filteredReports;
  bool loading = false;
  bool filterAttempted = false;

  @override
  Widget build(BuildContext context) {
    final accent = primaryColor;
    return Scaffold(
      appBar: AppBar(
        title: Text('Filter Reports',
            style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Disease Dropdown
            DropdownButtonFormField<String>(
              value: selectedDisease,
              hint: const Text('Select Disease'),
              decoration: _inputDecoration('Disease'),
              isExpanded: true,
              items: [
                DropdownMenuItem(value: null, child: Text("All Diseases")),
                ...diseases.map(
                  (d) => DropdownMenuItem(value: d, child: Text(d)),
                )
              ],
              onChanged: (v) => setState(() => selectedDisease = v),
            ),
            const SizedBox(
              height: 14,
            ),
            // Location field (State/District/City free search)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: TextFormField(
                cursorColor: primaryColor,
                cursorHeight: 22,
                controller: _locationController,
                decoration: _inputDecoration(
                    'State or District (search or leave blank for any)'),
              ),
            ),
            const SizedBox(
              height: 14,
            ),
            // Severity Dropdown
            DropdownButtonFormField<String>(
              value: selectedSeverity,
              hint: const Text('Select Severity'),
              decoration: _inputDecoration('Severity'),
              isExpanded: true,
              items: [
                DropdownMenuItem(value: null, child: Text("All Severities")),
                ...severityList.map(
                  (s) => DropdownMenuItem(value: s, child: Text(s)),
                )
              ],
              onChanged: (v) => setState(() => selectedSeverity = v),
            ),
            const SizedBox(
              height: 16,
            ),
            // Time Range Dropdown
            DropdownButtonFormField<String>(
              value: selectedTime,
              hint: const Text('Select Time Range'),
              decoration: _inputDecoration('Time Range'),
              isExpanded: true,
              items: [
                DropdownMenuItem(value: null, child: Text("All Time")),
                ...timeRanges.map(
                  (t) => DropdownMenuItem(value: t, child: Text(t)),
                )
              ],
              onChanged: (v) => setState(() => selectedTime = v),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                onPressed: _applyFilters,
                icon: const Icon(Icons.search, color: Colors.white),
                label: const Text('Apply Filters',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 10),
            if (loading)
              const Center(
                  child: CircularProgressIndicator(
                color: primaryColor,
              )),
            if (!loading && filteredReports != null)
              Expanded(
                  child: filteredReports!.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 36),
                            child: Text(
                              filterAttempted
                                  ? 'No matching reports found.'
                                  : 'No filters applied yet.',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredReports!.length,
                          itemBuilder: (ctx, i) {
                            final r = filteredReports![i];
                            String disease =
                                r.diseaseDetails?.diseaseName ?? '-';
                            String sev = r.severity ?? '-';
                            String dt = '-';
                            if (r.createdAt != null) {
                              try {
                                dt = DateFormat('yyyy-MM-dd')
                                    .format(DateTime.parse(r.createdAt!));
                              } catch (_) {}
                            }
                            int caseCount = r.caseDetails?.affectedCount ?? 0;
                            String loc = r.location?.district ??
                                r.location?.state ??
                                '-';
                            return _reportTile(
                                disease, sev, loc, dt, caseCount);
                          },
                        )),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primaryColor, width: 2),
        ),
        floatingLabelStyle: TextStyle(color: primaryColor));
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
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: vcol.withOpacity(0.18),
          child: Icon(Icons.assignment, color: vcol, size: 26),
        ),
        title: Text('$ds${loc != '-' ? ' - $loc' : ''}'),
        subtitle: Text('Severity: $sev • Cases: $count\n$dt'),
      ),
    );
  }

  void _applyFilters() async {
    setState(() {
      loading = true;
      filterAttempted = true;
    });

    final resp = await Api.getAllReports();
    List<Report> all = resp?.data ?? [];

    String locationQuery = _locationController.text.trim().toLowerCase();

    filteredReports = all.where((r) {
      bool diseaseMatch = selectedDisease == null ||
          (r.diseaseDetails?.diseaseName
                  ?.toLowerCase()
                  .contains(selectedDisease!.toLowerCase()) ??
              false);

      // Location match: if locationQuery is not empty, check if state or district contains the query
      bool locationMatch = locationQuery.isEmpty ||
          (r.location?.district?.toLowerCase().contains(locationQuery) ??
              false) ||
          (r.location?.state?.toLowerCase().contains(locationQuery) ?? false);

      bool sevMatch = selectedSeverity == null ||
          (r.severity?.toLowerCase() == selectedSeverity!.toLowerCase());

      bool dateMatch = true;
      if (selectedTime != null && r.createdAt != null) {
        final now = DateTime.now();
        final created = DateTime.tryParse(r.createdAt!);
        if (created != null) {
          if (selectedTime == 'Last 7 Days') {
            dateMatch = now.difference(created).inDays <= 7;
          } else if (selectedTime == 'Last 30 Days') {
            dateMatch = now.difference(created).inDays <= 30;
          } else if (selectedTime == 'Last 90 Days') {
            dateMatch = now.difference(created).inDays <= 90;
          }
          // 'All Time': always true
        }
      }

      return diseaseMatch && locationMatch && sevMatch && dateMatch;
    }).toList();

    setState(() => loading = false);
  }
}
