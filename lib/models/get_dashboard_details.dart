import 'dart:convert';

GetDashboardDetails GetDashboardDetailsFromJson(String str) =>
    GetDashboardDetails.fromJson(json.decode(str));

String GetDashboardDetailsToJson(GetDashboardDetails data) => json.encode(data.toJson());

class GetDashboardDetails {
    bool? success;
    Data? data;

    GetDashboardDetails({this.success, this.data});

    GetDashboardDetails.fromJson(Map<String, dynamic> json) {
        success = json["success"];
        data = json["data"] == null ? null : Data.fromJson(json["data"]);
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["success"] = success;
        if(data != null) {
            _data["data"] = data?.toJson();
        }
        return _data;
    }
}

class Data {
    Overview? overview;
    List<TopDiseases>? topDiseases;
    List<StateDistribution>? stateDistribution;
    List<TrendData>? trendData;
    List<ReportTypes>? reportTypes;
    List<Channels>? channels;

    Data({this.overview, this.topDiseases, this.stateDistribution, this.trendData, this.reportTypes, this.channels});

    Data.fromJson(Map<String, dynamic> json) {
        overview = json["overview"] == null ? null : Overview.fromJson(json["overview"]);
        topDiseases = json["topDiseases"] == null ? null : (json["topDiseases"] as List).map((e) => TopDiseases.fromJson(e)).toList();
        stateDistribution = json["stateDistribution"] == null ? null : (json["stateDistribution"] as List).map((e) => StateDistribution.fromJson(e)).toList();
        trendData = json["trendData"] == null ? null : (json["trendData"] as List).map((e) => TrendData.fromJson(e)).toList();
        reportTypes = json["reportTypes"] == null ? null : (json["reportTypes"] as List).map((e) => ReportTypes.fromJson(e)).toList();
        channels = json["channels"] == null ? null : (json["channels"] as List).map((e) => Channels.fromJson(e)).toList();
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        if(overview != null) {
            _data["overview"] = overview?.toJson();
        }
        if(topDiseases != null) {
            _data["topDiseases"] = topDiseases?.map((e) => e.toJson()).toList();
        }
        if(stateDistribution != null) {
            _data["stateDistribution"] = stateDistribution?.map((e) => e.toJson()).toList();
        }
        if(trendData != null) {
            _data["trendData"] = trendData?.map((e) => e.toJson()).toList();
        }
        if(reportTypes != null) {
            _data["reportTypes"] = reportTypes?.map((e) => e.toJson()).toList();
        }
        if(channels != null) {
            _data["channels"] = channels?.map((e) => e.toJson()).toList();
        }
        return _data;
    }
}

class Channels {
    String? channel;
    int? count;

    Channels({this.channel, this.count});

    Channels.fromJson(Map<String, dynamic> json) {
        channel = json["channel"];
        count = json["count"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["channel"] = channel;
        _data["count"] = count;
        return _data;
    }
}

class ReportTypes {
    String? type;
    int? count;

    ReportTypes({this.type, this.count});

    ReportTypes.fromJson(Map<String, dynamic> json) {
        type = json["type"];
        count = json["count"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["type"] = type;
        _data["count"] = count;
        return _data;
    }
}

class TrendData {
    String? date;
    int? count;

    TrendData({this.date, this.count});

    TrendData.fromJson(Map<String, dynamic> json) {
        date = json["date"];
        count = json["count"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["date"] = date;
        _data["count"] = count;
        return _data;
    }
}

class StateDistribution {
    String? state;
    int? cases;
    int? highRisk;

    StateDistribution({this.state, this.cases, this.highRisk});

    StateDistribution.fromJson(Map<String, dynamic> json) {
        state = json["state"];
        cases = json["cases"];
        highRisk = json["highRisk"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["state"] = state;
        _data["cases"] = cases;
        _data["highRisk"] = highRisk;
        return _data;
    }
}

class TopDiseases {
    String? name;
    int? cases;
    int? affected;

    TopDiseases({this.name, this.cases, this.affected});

    TopDiseases.fromJson(Map<String, dynamic> json) {
        name = json["name"];
        cases = json["cases"];
        affected = json["affected"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["name"] = name;
        _data["cases"] = cases;
        _data["affected"] = affected;
        return _data;
    }
}

class Overview {
    int? totalReports;
    int? recentReports;
    int? activeAlerts;
    int? criticalAlerts;
    int? totalAffected;
    int? totalDeaths;
    String? percentChange;

    Overview({this.totalReports, this.recentReports, this.activeAlerts, this.criticalAlerts, this.totalAffected, this.totalDeaths, this.percentChange});

    Overview.fromJson(Map<String, dynamic> json) {
        totalReports = json["totalReports"];
        recentReports = json["recentReports"];
        activeAlerts = json["activeAlerts"];
        criticalAlerts = json["criticalAlerts"];
        totalAffected = json["totalAffected"];
        totalDeaths = json["totalDeaths"];
        percentChange = json["percentChange"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["totalReports"] = totalReports;
        _data["recentReports"] = recentReports;
        _data["activeAlerts"] = activeAlerts;
        _data["criticalAlerts"] = criticalAlerts;
        _data["totalAffected"] = totalAffected;
        _data["totalDeaths"] = totalDeaths;
        _data["percentChange"] = percentChange;
        return _data;
    }
}