// ignore_for_file: prefer_const_constructors, use_build_context_synchronously, unused_import, avoid_print, prefer_const_literals_to_create_immutables, unused_element

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:swasthone/constants/colors.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/constants/toast.dart';
import 'package:swasthone/pages/home_page.dart';
import 'package:swasthone/services/api.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});
  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _subDistrictController = TextEditingController();
  final TextEditingController _villageController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _casesController = TextEditingController();
  final TextEditingController _deathsController = TextEditingController();
  final TextEditingController _suspectedController = TextEditingController();
  final TextEditingController _symptomsController = TextEditingController();
  final TextEditingController _onsetController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController location = TextEditingController();

  // String gps = 'Unknown';
  String? selectedDisease;
  String? reportType;
  String? selectedState;
  DateTime? onsetDate;
  bool _submitting = false;
  bool _isFetchingLocation = false;
  bool isLoading = false;

  final List<String> diseases = [
    'Dengue',
    'Malaria',
    'Cholera',
    'COVID-19',
    'Rabies',
    'Influenza'
  ];
  final List<String> states = [
    'Maharashtra',
    'Delhi',
    'Karnataka',
    'Tamil',
    'West'
  ];

  @override
  void initState() {
    super.initState();
    _fetchAndShowLocation(); // ONLY this
    selectedDisease = diseases.isNotEmpty ? diseases[0] : null;
    selectedState = states.isNotEmpty ? states[0] : null;
    reportType = 'Human';
  }

  void _fetchAndShowLocation() async {
    setState(() => _isFetchingLocation = true);
    try {
      Position position = await _getCurrentLocation();
      setState(() {
        location.text = "${position.latitude}, ${position.longitude}";
        _isFetchingLocation = false;
      });
    } catch (e) {
      setState(() {
        location.text = "Unknown";
        _isFetchingLocation = false;
      });
      print('Error getting location: $e');
      // Optional: Show a toast or snackbar
      showToast(context, "Location unavailable: $e", 3);
    }
  }

  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Ask user to enable GPS
      await Geolocator.openLocationSettings();
      throw Exception('Location services are disabled. Please enable GPS.');
    }

    // Check for permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permissions are permanently denied, please enable them from app settings.',
      );
    }

    // If all good, get current position
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  void _pickOnsetDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: onsetDate ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: primaryColor),
        ),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (picked != null) {
      setState(() {
        onsetDate = picked;
        _onsetController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  void _submitForm() async {
    if ((selectedDisease == null || selectedDisease!.trim().isEmpty) ||
        (selectedState == null || selectedState!.trim().isEmpty) ||
        (reportType == null || reportType!.trim().isEmpty)) {
      showToast(context, "Please select Disease, State, and Report Type.", 3);
      return;
    }

    if (_districtController.text.trim().isEmpty) {
      showToast(context, "District is required.", 3);
      return;
    }

    if (!_formKey.currentState!.validate()) return;
    setState(() {
      isLoading = true;
    });

    setState(() => _submitting = true);

    final String district = _districtController.text.trim();
    final String subDistrict = _subDistrictController.text.trim();
    final String village = _villageController.text.trim();
    final String pincode = _pincodeController.text.trim();
    final String reporterName = _nameController.text.trim();
    final String reporterPhone = _phoneController.text.trim();

    List<String> symptoms = _symptomsController.text.isNotEmpty
        ? _symptomsController.text.split(',').map((e) => e.trim()).toList()
        : [];

    DateTime? pickedOnset = onsetDate;
    String? onsetIso =
        pickedOnset != null ? pickedOnset.toIso8601String() : null;

    if (onsetIso == null) {
      showToast(context, "Please select onset date.", 3);
      setState(() => _submitting = false);
      return;
    }

    // Parse coordinates safely
    double lat = 0.0, lng = 0.0;
    try {
      var parts = location.text.split(",");
      if (parts.length == 2) {
        lat = double.tryParse(parts[0].trim()) ?? 0;
        lng = double.tryParse(parts[1].trim()) ?? 0;
      }
    } catch (_) {}

    final Map<String, dynamic> body = {
      "sourceChannel": "Mobile",
      "reportType": reportType!.trim(),

      // disease fields (flat)
      "diseaseName": selectedDisease!.trim(),
      "diseaseCategory": "Unknown",
      "isZoonotic": false,

      // location fields (flat)
      "country": "India",
      "state": selectedState!.trim(),
      "district": district,
      "subDistrict": subDistrict,
      "village": village,
      "pincode": pincode,

      // GPS
      "coordinates": {
        "latitude": lat,
        "longitude": lng,
      },

      // case details (flat)
      "affectedCount": int.tryParse(_casesController.text.trim()) ?? 1,
      "deathCount": int.tryParse(_deathsController.text.trim().trim()) ?? 0,
      "suspectedCases": int.tryParse(_suspectedController.text.trim()) ?? 0,
      "symptoms": symptoms,
      "onsetDate": onsetIso,

      // reporter
      "reporterName": reporterName,
      "reporterPhone": reporterPhone,
      "reporterEmail": "",
      "reporterRole": "Citizen",
      "organization": "Individual",

      // fixed values
      "severity": "Medium",
      "priority": 3,
      "status": "Pending"
    };

    try {
      print("Submitting body: $body");
      final response = await Api.createReport(body);

      setState(() => _submitting = false);

      if (response.statusCode == 200 || response.statusCode == 201) {
        showToast(context, "Report submitted successfully!", 3);

        await Future.delayed(Duration(seconds: 1));

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
              builder: (_) => HomePage(
                  )),
          (route) => false,
        );
      } else {
        print("Error: ${response.body}");
        showToast(context, "Error: ${response.body}", 3);
      }
    } catch (e) {
      setState(() => _submitting = false);
      showToast(context, "Failed: $e", 3);
    }
  }

  void _resetFields() {
    _districtController.clear();
    _subDistrictController.clear();
    _villageController.clear();
    _pincodeController.clear();
    _casesController.clear();
    _deathsController.clear();
    _suspectedController.clear();
    _symptomsController.clear();
    _onsetController.clear();
    _nameController.clear();
    _phoneController.clear();
    setState(() {
      selectedDisease = diseases[0];
      reportType = 'Human';
      selectedState = states[0];
      onsetDate = null;
    });
  }

  @override
  void dispose() {
    _districtController.dispose();
    _subDistrictController.dispose();
    _villageController.dispose();
    _pincodeController.dispose();
    _casesController.dispose();
    _deathsController.dispose();
    _suspectedController.dispose();
    _symptomsController.dispose();
    _onsetController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Create Report',
          style: GoogleFonts.playfairDisplay(
              fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(children: [
                  Icon(Icons.location_on, color: primaryColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _isFetchingLocation
                        ? Row(
                            children: [
                              SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: primaryColor),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Fetching location...",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: textColor),
                              ),
                            ],
                          )
                        : Text('GPS: ${location.text}',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, color: textColor)),
                  ),
                  TextButton(
                    onPressed:
                        _isFetchingLocation ? null : _fetchAndShowLocation,
                    child: const Text(
                      'Refresh',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: primaryColor,
                        decorationThickness: 2,
                      ),
                    ),
                  )
                ]),
              ),
            ),
            const SizedBox(height: 10),

            Text(
              'Enter details of disease to send the report',
              style: TextStyle(fontWeight: FontWeight.w500, color: textColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            if (reportType != "Environment") ...[
              _sectionHeader('Disease Name *', icon: Icons.medical_services),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: diseases.map((d) {
                  return _chipButton(
                    d,
                    selected: selectedDisease == d,
                    icon: _diseaseIcon(d),
                    onTap: () => setState(() => selectedDisease = d),
                  );
                }).toList(),
              ),
              SizedBox(height: 18),
            ],
            const SizedBox(height: 18),

            // Section: Report Type
            _sectionHeader('Report Type *', icon: Icons.assignment_ind),
            Row(children: [
              Expanded(
                child: _chipButton(
                  'Human',
                  selected: reportType == 'Human',
                  icon: Icons.person,
                  onTap: () => setState(() => reportType = 'Human'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _chipButton(
                  'Animal',
                  selected: reportType == 'Animal',
                  icon: Icons.pets,
                  onTap: () => setState(() => reportType = 'Animal'),
                ),
              ),
            ]),
            const SizedBox(height: 10),
            _chipButton(
              'Environment',
              selected: reportType == 'Environment',
              icon: Icons.public,
              onTap: () => setState(() => reportType = 'Environment'),
            ),
            const SizedBox(height: 18),

            // Section: State
            _sectionHeader('State *', icon: Icons.place),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: states.map((s) {
                return _chipButton(
                  s,
                  selected: selectedState == s,
                  icon: Icons.flag,
                  onTap: () => setState(() => selectedState = s),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  _formField(_districtController, 'District *',
                      'e.g., Mumbai, Bangalore',
                      requiredField: true, icon: Icons.location_city),
                  _formField(_subDistrictController, 'Sub-District', 'Optional',
                      icon: Icons.apartment),
                  _formField(_villageController, 'Village', 'Optional',
                      icon: Icons.villa),
                  _formField(_pincodeController, 'Pincode', 'Optional',
                      icon: Icons.pin, keyboardType: TextInputType.number),
                  _formField(
                      _casesController, 'Number of Cases *', 'Enter number',
                      requiredField: true,
                      icon: Icons.groups,
                      keyboardType: TextInputType.number),
                  _formField(_deathsController, 'Deaths', '0 if none',
                      icon: Icons.cancel, keyboardType: TextInputType.number),
                  _formField(
                      _suspectedController, 'Suspected Cases', '0 if none',
                      icon: Icons.question_mark,
                      keyboardType: TextInputType.number),
                  _formField(_symptomsController, 'Symptoms (comma separated)',
                      'e.g., fever, cough, rash',
                      icon: Icons.sick),
                  _formField(_onsetController, 'Onset Date*', '',
                      icon: Icons.calendar_today,
                      readOnly: true,
                      suffixIcon: IconButton(
                          icon: const Icon(Icons.date_range),
                          onPressed: _pickOnsetDate)),
                  _formField(_nameController, 'Your Name', 'Your full name',
                      icon: Icons.person_outline),
                  _formField(_phoneController, 'Phone', 'Mobile number',
                      icon: Icons.phone, keyboardType: TextInputType.phone),
                  const SizedBox(height: 24),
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
                      onPressed: _submitting ? null : _submitForm,
                      child: _submitting
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                  color: primaryColor, strokeWidth: 2))
                          : const Text('Submit Report'),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, {required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(children: [
        Icon(icon, color: primaryColor),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
              fontWeight: FontWeight.bold, color: textColor, fontSize: 16),
        ),
      ]),
    );
  }

  Widget _formField(TextEditingController controller, String label, String hint,
      {bool requiredField = false,
      IconData? icon,
      TextInputType keyboardType = TextInputType.text,
      bool readOnly = false,
      Widget? suffixIcon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        cursorColor: primaryColor,
        cursorHeight: 22,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon, color: primaryColor) : null,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.withOpacity(0.7)),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          suffixIcon: suffixIcon,
          floatingLabelStyle:
              TextStyle(color: primaryColor), // color when focused
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: primaryColor, width: 2),
          ),
        ),
        keyboardType: keyboardType,
        readOnly: readOnly,
        validator: requiredField
            ? (v) => (v == null || v.isEmpty) ? 'Required' : null
            : null,
      ),
    );
  }

  IconData _diseaseIcon(String name) {
    switch (name) {
      case 'Dengue':
        return Icons.bug_report;
      case 'Malaria':
        return Icons.water_drop;
      case 'Cholera':
        return Icons.opacity;
      case 'COVID-19':
        return Icons.coronavirus;
      case 'Rabies':
        return Icons.pets;
      case 'Influenza':
        return Icons.air;
      default:
        return Icons.local_hospital;
    }
  }

  Widget _chipButton(String text,
      {bool selected = false, IconData? icon, void Function()? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: selected ? primaryColor : secondaryColor,
              width: selected ? 2 : 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon,
                  color: selected ? Colors.white : primaryColor, size: 20),
              const SizedBox(width: 6),
            ],
            Text(
              text,
              style: TextStyle(
                color: selected ? Colors.white : textColor,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
