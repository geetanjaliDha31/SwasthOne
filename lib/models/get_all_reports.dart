import 'dart:convert';

GetAllReports GetAllReportsFromJson(String str) =>
    GetAllReports.fromJson(json.decode(str));

class GetAllReports {
  bool? success;
  List<Report>? data;

  GetAllReports({this.success, this.data});

  GetAllReports.fromJson(Map<String, dynamic> json) {
    success = json["success"];
    data = json["data"] == null
        ? []
        : (json["data"] as List).map((x) => Report.fromJson(x)).toList();
  }
}

class Report {
  // Add only fields you'll use for display—for simplicity here
  DiseaseDetails? diseaseDetails;
  LocationDetails? location;
  CaseDetails? caseDetails;
  String? severity;
  String? createdAt;

  Report(
      {this.diseaseDetails,
      this.location,
      this.caseDetails,
      this.severity,
      this.createdAt});

  Report.fromJson(Map<String, dynamic> json) {
    diseaseDetails = json["diseaseDetails"] != null
        ? DiseaseDetails.fromJson(json["diseaseDetails"])
        : null;
    location = json["location"] != null
        ? LocationDetails.fromJson(json["location"])
        : null;
    caseDetails = json["caseDetails"] != null
        ? CaseDetails.fromJson(json["caseDetails"])
        : null;
    severity = json["severity"];
    createdAt = json["createdAt"];
  }
}

class DiseaseDetails {
  String? diseaseName;

  DiseaseDetails({this.diseaseName});

  DiseaseDetails.fromJson(Map<String, dynamic> json) {
    diseaseName = json["diseaseName"];
  }
}

class LocationDetails {
  String? district;
  String? state;

  LocationDetails({this.district, this.state});

  LocationDetails.fromJson(Map<String, dynamic> json) {
    district = json["district"];
    state = json['state'];
  }
}

class CaseDetails {
  int? affectedCount;

  CaseDetails({this.affectedCount});

  CaseDetails.fromJson(Map<String, dynamic> json) {
    affectedCount = json["affectedCount"];
  }
}

// class Pagination {
//   int? total;
//   int? page;
//   int? pages;
//   int? limit;

//   Pagination({this.total, this.page, this.pages, this.limit});

//   Pagination.fromJson(Map<String, dynamic> json) {
//     total = json["total"];
//     page = json["page"];
//     pages = json["pages"];
//     limit = json["limit"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["total"] = total;
//     _data["page"] = page;
//     _data["pages"] = pages;
//     _data["limit"] = limit;
//     return _data;
//   }
// }

// class Data {
//   DiseaseDetails? diseaseDetails;
//   Location? location;
//   CaseDetails? caseDetails;
//   Reporter? reporter;
//   AiAnalysis? aiAnalysis;
//   Verification? verification;
//   Metadata? metadata;
//   String? id;
//   String? sourceChannel;
//   String? reportType;
//   String? severity;
//   int? priority;
//   String? status;
//   String? reportId;
//   List<dynamic>? attachments;
//   String? createdAt;
//   String? updatedAt;
//   int? v;

//   Data(
//       {this.diseaseDetails,
//       this.location,
//       this.caseDetails,
//       this.reporter,
//       this.aiAnalysis,
//       this.verification,
//       this.metadata,
//       this.id,
//       this.sourceChannel,
//       this.reportType,
//       this.severity,
//       this.priority,
//       this.status,
//       this.reportId,
//       this.attachments,
//       this.createdAt,
//       this.updatedAt,
//       this.v});

//   Data.fromJson(Map<String, dynamic> json) {
//     diseaseDetails = json["diseaseDetails"] == null
//         ? null
//         : DiseaseDetails.fromJson(json["diseaseDetails"]);
//     location =
//         json["location"] == null ? null : Location.fromJson(json["location"]);
//     caseDetails = json["caseDetails"] == null
//         ? null
//         : CaseDetails.fromJson(json["caseDetails"]);
//     reporter =
//         json["reporter"] == null ? null : Reporter.fromJson(json["reporter"]);
//     aiAnalysis = json["aiAnalysis"] == null
//         ? null
//         : AiAnalysis.fromJson(json["aiAnalysis"]);
//     verification = json["verification"] == null
//         ? null
//         : Verification.fromJson(json["verification"]);
//     metadata =
//         json["metadata"] == null ? null : Metadata.fromJson(json["metadata"]);
//     id = json["_id"];
//     sourceChannel = json["sourceChannel"];
//     reportType = json["reportType"];
//     severity = json["severity"];
//     priority = json["priority"];
//     status = json["status"];
//     reportId = json["reportId"];
//     attachments = json["attachments"] ?? [];
//     createdAt = json["createdAt"];
//     updatedAt = json["updatedAt"];
//     v = json["__v"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     if (diseaseDetails != null) {
//       _data["diseaseDetails"] = diseaseDetails?.toJson();
//     }
//     if (location != null) {
//       _data["location"] = location?.toJson();
//     }
//     if (caseDetails != null) {
//       _data["caseDetails"] = caseDetails?.toJson();
//     }
//     if (reporter != null) {
//       _data["reporter"] = reporter?.toJson();
//     }
//     if (aiAnalysis != null) {
//       _data["aiAnalysis"] = aiAnalysis?.toJson();
//     }
//     if (verification != null) {
//       _data["verification"] = verification?.toJson();
//     }
//     if (metadata != null) {
//       _data["metadata"] = metadata?.toJson();
//     }
//     _data["_id"] = id;
//     _data["sourceChannel"] = sourceChannel;
//     _data["reportType"] = reportType;
//     _data["severity"] = severity;
//     _data["priority"] = priority;
//     _data["status"] = status;
//     _data["reportId"] = reportId;
//     if (attachments != null) {
//       _data["attachments"] = attachments;
//     }
//     _data["createdAt"] = createdAt;
//     _data["updatedAt"] = updatedAt;
//     _data["__v"] = v;
//     return _data;
//   }
// }

// class Metadata {
//   String? ipAddress;
//   String? userAgent;
//   String? languageUsed;

//   Metadata({this.ipAddress, this.userAgent, this.languageUsed});

//   Metadata.fromJson(Map<String, dynamic> json) {
//     ipAddress = json["ipAddress"];
//     userAgent = json["userAgent"];
//     languageUsed = json["languageUsed"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["ipAddress"] = ipAddress;
//     _data["userAgent"] = userAgent;
//     _data["languageUsed"] = languageUsed;
//     return _data;
//   }
// }

// class Verification {
//   bool? isVerified;

//   Verification({this.isVerified});

//   Verification.fromJson(Map<String, dynamic> json) {
//     isVerified = json["isVerified"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["isVerified"] = isVerified;
//     return _data;
//   }
// }

// class AiAnalysis {
//   bool? isAnomaly;
//   List<dynamic>? correlatedReports;
//   List<dynamic>? tags;
//   int? riskScore;

//   AiAnalysis(
//       {this.isAnomaly, this.correlatedReports, this.tags, this.riskScore});

//   AiAnalysis.fromJson(Map<String, dynamic> json) {
//     isAnomaly = json["isAnomaly"];
//     correlatedReports = json["correlatedReports"] ?? [];
//     tags = json["tags"] ?? [];
//     riskScore = json["riskScore"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["isAnomaly"] = isAnomaly;
//     if (correlatedReports != null) {
//       _data["correlatedReports"] = correlatedReports;
//     }
//     if (tags != null) {
//       _data["tags"] = tags;
//     }
//     _data["riskScore"] = riskScore;
//     return _data;
//   }
// }

// class Reporter {
//   String? name;
//   String? phone;
//   String? email;
//   String? role;
//   String? organization;

//   Reporter({this.name, this.phone, this.email, this.role, this.organization});

//   Reporter.fromJson(Map<String, dynamic> json) {
//     name = json["name"];
//     phone = json["phone"];
//     email = json["email"];
//     role = json["role"];
//     organization = json["organization"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["name"] = name;
//     _data["phone"] = phone;
//     _data["email"] = email;
//     _data["role"] = role;
//     _data["organization"] = organization;
//     return _data;
//   }
// }

// class CaseDetails {
//   int? affectedCount;
//   int? deathCount;
//   int? suspectedCases;
//   List<dynamic>? symptoms;
//   String? reportDate;

//   CaseDetails(
//       {this.affectedCount,
//       this.deathCount,
//       this.suspectedCases,
//       this.symptoms,
//       this.reportDate});

//   CaseDetails.fromJson(Map<String, dynamic> json) {
//     affectedCount = json["affectedCount"];
//     deathCount = json["deathCount"];
//     suspectedCases = json["suspectedCases"];
//     symptoms = json["symptoms"] ?? [];
//     reportDate = json["reportDate"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["affectedCount"] = affectedCount;
//     _data["deathCount"] = deathCount;
//     _data["suspectedCases"] = suspectedCases;
//     if (symptoms != null) {
//       _data["symptoms"] = symptoms;
//     }
//     _data["reportDate"] = reportDate;
//     return _data;
//   }
// }

// class Location {
//   Coordinates? coordinates;
//   String? state;
//   String? district;
//   String? subDistrict;
//   String? village;
//   String? pincode;
//   String? country;

//   Location(
//       {this.coordinates,
//       this.state,
//       this.district,
//       this.subDistrict,
//       this.village,
//       this.pincode,
//       this.country});

//   Location.fromJson(Map<String, dynamic> json) {
//     coordinates = json["coordinates"] == null
//         ? null
//         : Coordinates.fromJson(json["coordinates"]);
//     state = json["state"];
//     district = json["district"];
//     subDistrict = json["subDistrict"];
//     village = json["village"];
//     pincode = json["pincode"];
//     country = json["country"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     if (coordinates != null) {
//       _data["coordinates"] = coordinates?.toJson();
//     }
//     _data["state"] = state;
//     _data["district"] = district;
//     _data["subDistrict"] = subDistrict;
//     _data["village"] = village;
//     _data["pincode"] = pincode;
//     _data["country"] = country;
//     return _data;
//   }
// }

// class Coordinates {
//   String? type;
//   List<int>? coordinates;

//   Coordinates({this.type, this.coordinates});

//   Coordinates.fromJson(Map<String, dynamic> json) {
//     type = json["type"];
//     coordinates = json["coordinates"] == null
//         ? null
//         : List<int>.from(json["coordinates"]);
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["type"] = type;
//     if (coordinates != null) {
//       _data["coordinates"] = coordinates;
//     }
//     return _data;
//   }
// }

// class DiseaseDetails {
//   String? diseaseName;
//   String? diseaseCategory;
//   bool? isZoonotic;

//   DiseaseDetails({this.diseaseName, this.diseaseCategory, this.isZoonotic});

//   DiseaseDetails.fromJson(Map<String, dynamic> json) {
//     diseaseName = json["diseaseName"];
//     diseaseCategory = json["diseaseCategory"];
//     isZoonotic = json["isZoonotic"];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["diseaseName"] = diseaseName;
//     _data["diseaseCategory"] = diseaseCategory;
//     _data["isZoonotic"] = isZoonotic;
//     return _data;
//   }
// }
