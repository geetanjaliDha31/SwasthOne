import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:swasthone/models/get_alerts.dart';
import 'package:swasthone/models/get_all_reports.dart';
import 'package:swasthone/models/get_dashboard_details.dart';
import 'package:swasthone/models/get_trends_and_analytics.dart';

class Api {
  static const baseUrl = 'https://swasth-one.onrender.com/api';

  //submit report
  static Future<http.Response> createReport(Map<String, dynamic> data) async {
    final url = Uri.parse("$baseUrl/reports");
    return await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
  }

  // get reports history
  static Future<GetAllReports?> getAllReports() async {
    final url = Uri.parse("$baseUrl/reports");
    final resp = await http.get(url);
    if (resp.statusCode == 200) {
      return GetAllReportsFromJson(resp.body);
    }
    return null;
  }

  //get dashboard details
  static Future<GetDashboardDetails?> getDashboardDetails() async {
    final url = Uri.parse("$baseUrl/analytics/dashboard");
    final resp = await http.get(url);

    if (resp.statusCode == 200) {
      return GetDashboardDetailsFromJson(resp.body);
    }
    return null;
  }

  // get trends & analytics
  static Future<GetTrendsAndAnalytics?> getTrendsAndAnalytics() async {
    final url = Uri.parse("$baseUrl/analytics/trends");
    final resp = await http.get(url);

    if (resp.statusCode == 200) {
      return GetTrendsAndAnalyticsFromJson(resp.body);
    }
    return null;
  }

  //create alerts
  static Future<http.Response> createAlert(Map<String, dynamic> data) async {
    final url = Uri.parse("$baseUrl/alerts");
    return await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
  }

  //get alerts
  static Future<GetAlerts?> getAlerts() async {
    final url = Uri.parse("$baseUrl/alerts");
    final resp = await http.get(url);
    if (resp.statusCode == 200) {
      return GetAlertsFromJson(resp.body);
    }
    return null;
  }
}
