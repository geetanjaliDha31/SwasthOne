// ignore_for_file: prefer_const_constructors, use_build_context_synchronously, prefer_interpolation_to_compose_strings, avoid_print, deprecated_member_use, unnecessary_brace_in_string_interps

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swasthone/constants/drawer.dart';
import 'package:swasthone/constants/toast.dart';
import 'package:swasthone/services/api.dart';
import 'package:swasthone/constants/colors.dart'; // Use your colors file
import 'package:speech_to_text/speech_to_text.dart' as stt;

class VoiceReportPage extends StatefulWidget {
  const VoiceReportPage({Key? key}) : super(key: key);

  @override
  State<VoiceReportPage> createState() => _VoiceReportPageState();
}

class _VoiceReportPageState extends State<VoiceReportPage> {
  final stt.SpeechToText _speech = stt.SpeechToText();

  final TextEditingController _diseaseController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _casesController = TextEditingController();
  final TextEditingController _deathsController = TextEditingController();

  bool _isListening = false;
  bool _isLoading = false;
  String _lastResult = '';

  @override
  void dispose() {
    _speech.stop();
    _diseaseController.dispose();
    _locationController.dispose();
    _casesController.dispose();
    _deathsController.dispose();
    super.dispose();
  }

  void _parseAndFillAllFields(String text) {
    String input = text.toLowerCase() + ' ';
    Map<String, TextEditingController> fieldMap = {
      'disease': _diseaseController,
      'location': _locationController,
      'cases': _casesController,
      'deaths': _deathsController,
    };

    Map<String, List<String>> keys = {
      'disease': ['disease','diagnosis','illness','condition'],
      'location': ['location', 'city', 'place'],
      'cases': ['cases', 'case'],
      'deaths': ['deaths', 'death'],
    };

    String joinedFields = keys.values.expand((x) => x).join('|');
    RegExp fieldPattern = RegExp(
      r'(' +
          joinedFields +
          r')\s+([^\s]+(?:\s(?!(' +
          joinedFields +
          r')\s)[^\s]+)*)',
      caseSensitive: false,
    );

    for (final match in fieldPattern.allMatches(input)) {
      String fieldToken = match.group(1)?.trim() ?? '';
      String value = match.group(2)?.trim() ?? '';
      String? field;
      keys.forEach((canonical, synonyms) {
        if (synonyms.contains(fieldToken)) field = canonical;
      });
      if (field != null && value.isNotEmpty) {
        fieldMap[field!]!.text = value;
      }
    }
  }

  Future<void> _toggleListen() async {
    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }

    bool available = await _speech.initialize(
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') {
          setState(() => _isListening = false);
        }
      },
      onError: (error) {
        setState(() => _isListening = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Speech error: $error')));
      },
    );
    if (available) {
      setState(() {
        _lastResult = '';
        _isListening = true;
      });
      await _speech.listen(
        localeId: 'en-IN',
        onResult: (val) {
          setState(() {
            _lastResult = val.recognizedWords;
          });
          if (val.finalResult) {
            _parseAndFillAllFields(val.recognizedWords);
          }
        },
      );
    }
  }

  Future<void> _submitForm() async {
    if (_diseaseController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _casesController.text.isEmpty ||
        _deathsController.text.isEmpty) {
      showToast(context, "Please fill all fields before submitting.", 3);
      return;
    }
    setState(() => _isLoading = true);

    final data = {
      "sourceChannel": "Voice",
      "reportType": "Human",
      "diseaseName": _diseaseController.text.trim(),
      "diseaseCategory": "Unknown",
      "isZoonotic": false,
      "state": "Unknown",
      "district": _locationController.text.trim(),
      "subDistrict": "Unknown",
      "village": "Unknown",
      "pincode": "",
      "affectedCount": int.tryParse(_casesController.text.trim()) ?? 1,
      "deathCount": int.tryParse(_deathsController.text.trim()) ?? 0,
      "suspectedCases": 0,
      "symptoms": [],
      "reporterName": "",
      "reporterPhone": "",
      "reporterEmail": "",
      "reporterRole": "Citizen",
      "organization": "Individual",
      "severity": (int.tryParse(_casesController.text.trim()) ?? 0) > 10
          ? "High"
          : "Medium",
      "language": "en",
      "coordinates": {"latitude": 0, "longitude": 0}
    };

    try {
      print("Submitting data: ${data}"); // For debugging submission data
      final resp = await Api.createReport(data);
      setState(() => _isLoading = false);

      if (resp.statusCode == 200 || resp.statusCode == 201) {
        _diseaseController.clear();
        _locationController.clear();
        _casesController.clear();
        _deathsController.clear();
        showToast(context, "Report submitted successfully!", 2);

        // Wait for the toast to show, then navigate
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.of(context).pushReplacementNamed('/home');
        });
      } else {
        print("API Error: ${resp.body}");
        showToast(context, 'Error: ${resp.body}', 3);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      showToast(context, 'Error submitting report: $e', 3);
    }
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    IconData? icon,
    TextInputType type = TextInputType.text,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: TextField(
        controller: controller,
        keyboardType: type,
        cursorColor: primaryColor,
        cursorHeight: 22,
        decoration: InputDecoration(
          prefixIcon: icon != null ? Icon(icon, color: primaryColor) : null,
          labelText: label,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.withOpacity(0.7)),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
          fillColor: backgroundColor2.withOpacity(0.2),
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Voice Report',
          style: GoogleFonts.playfairDisplay(
              fontSize: 20, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      drawer: AppDrawer(context),
      body: Center(
        child: Card(
          elevation: 8,
          margin: const EdgeInsets.all(18),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundColor: backgroundColor2,
                    radius: 35,
                    child: Icon(Icons.health_and_safety,
                        color: primaryColor, size: 34),
                  ),
                  const SizedBox(height: 14),
                  Text(
                      'Fill the health report by voice or typing.\nTap the mic to start speaking.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: Colors.grey[700])),
                  const SizedBox(height: 14),
                  _buildField(
                      label: "Disease",
                      controller: _diseaseController,
                      icon: Icons.medical_services,
                      hint: 'e.g. Dengue'),
                  _buildField(
                      label: "Location",
                      controller: _locationController,
                      icon: Icons.location_on,
                      hint: 'e.g. Mumbai'),
                  _buildField(
                      label: "Cases",
                      controller: _casesController,
                      icon: Icons.people,
                      hint: 'Number of cases',
                      type: TextInputType.number),
                  _buildField(
                      label: "Deaths",
                      controller: _deathsController,
                      icon: Icons.cancel,
                      hint: 'Number of deaths',
                      type: TextInputType.number),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: _toggleListen,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: _isListening
                            ? [
                                BoxShadow(
                                    color: primaryColor.withOpacity(0.28),
                                    blurRadius: 28,
                                    spreadRadius: 2)
                              ]
                            : [],
                        border: Border.all(
                          color: _isListening ? Colors.red : primaryColor,
                          width: 3,
                        ),
                      ),
                      child: CircleAvatar(
                        backgroundColor:
                            _isListening ? Colors.red : primaryColor,
                        radius: 32,
                        child: Icon(
                          _isListening ? Icons.mic : Icons.mic_none,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _isListening
                        ? 'Listening...'
                        : 'Tap the mic and say: "Disease Malaria Location Delhi Cases 12 Deaths 0"',
                    style: TextStyle(
                      color: _isListening ? Colors.red : Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (_lastResult.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        "Heard: $_lastResult",
                        style: TextStyle(
                            fontSize: 14, color: Colors.blueGrey[600]),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: primaryColor,
                      ),
                      onPressed: _isLoading ? null : _submitForm,
                      icon: const Icon(Icons.send, color: Colors.white),
                      label: _isLoading
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: primaryColor))
                          : const Text("Submit Report",
                              style:
                                  TextStyle(fontSize: 16, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
