import 'dart:convert';

GetTrendsAndAnalytics GetTrendsAndAnalyticsFromJson(String str) =>
    GetTrendsAndAnalytics.fromJson(json.decode(str));

String GetTrendsAndAnalyticsToJson(GetTrendsAndAnalytics data) =>
    json.encode(data.toJson());

class GetTrendsAndAnalytics {
  bool? success;
  List<Data>? data;

  GetTrendsAndAnalytics({this.success, this.data});

  GetTrendsAndAnalytics.fromJson(Map<String, dynamic> json) {
    success = json["success"];
    data = json["data"] == null
        ? null
        : (json["data"] as List).map((e) => Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["success"] = success;
    if (data != null) {
      _data["data"] = data?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class Data {
  String? id;
  List<Timeline>? timeline;
  int? totalCases;

  Data({this.id, this.timeline, this.totalCases});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["_id"];
    timeline = json["timeline"] == null
        ? null
        : (json["timeline"] as List).map((e) => Timeline.fromJson(e)).toList();
    totalCases = json["totalCases"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["_id"] = id;
    if (timeline != null) {
      _data["timeline"] = timeline?.map((e) => e.toJson()).toList();
    }
    _data["totalCases"] = totalCases;
    return _data;
  }
}

class Timeline {
  String? date;
  int? cases;
  int? deaths;

  Timeline({this.date, this.cases, this.deaths});

  Timeline.fromJson(Map<String, dynamic> json) {
    date = json["date"];
    cases = json["cases"];
    deaths = json["deaths"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["date"] = date;
    _data["cases"] = cases;
    _data["deaths"] = deaths;
    return _data;
  }
}
