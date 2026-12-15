/// Response models for the Sports Teams API.

/// API Response wrapper.
class SportsteamsResponse {
  final String status;
  final dynamic error;
  final SportsteamsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SportsteamsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SportsteamsResponse.fromJson(Map<String, dynamic> json) => SportsteamsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SportsteamsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Sports Teams API.

class SportsteamsData {
  String? query;
  dynamic league;
  num? count;
  List<SportsteamsDataTeamsItem>? teams;
  String? dataAsOf;

  SportsteamsData({
    this.query,
    this.league,
    this.count,
    this.teams,
    this.dataAsOf,
  });

  factory SportsteamsData.fromJson(Map<String, dynamic> json) => SportsteamsData(
      query: json['query'],
      league: json['league'],
      count: json['count'],
      teams: (json['teams'] as List?)?.map((e) => SportsteamsDataTeamsItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'],
    );
}

class SportsteamsDataTeamsItem {
  String? id;
  String? name;
  String? league;
  String? leagueName;
  String? sport;
  String? city;
  String? venue;
  num? founded;
  String? description;
  num? capacity;
  String? website;
  List<String>? nicknames;

  SportsteamsDataTeamsItem({
    this.id,
    this.name,
    this.league,
    this.leagueName,
    this.sport,
    this.city,
    this.venue,
    this.founded,
    this.description,
    this.capacity,
    this.website,
    this.nicknames,
  });

  factory SportsteamsDataTeamsItem.fromJson(Map<String, dynamic> json) => SportsteamsDataTeamsItem(
      id: json['id'],
      name: json['name'],
      league: json['league'],
      leagueName: json['leagueName'],
      sport: json['sport'],
      city: json['city'],
      venue: json['venue'],
      founded: json['founded'],
      description: json['description'],
      capacity: json['capacity'],
      website: json['website'],
      nicknames: (json['nicknames'] as List?)?.cast<String>(),
    );
}

class SportsteamsRequest {
  String? name;
  String? league;

  SportsteamsRequest({
    this.name,
    this.league,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (league != null) 'league': league,
    };
}
