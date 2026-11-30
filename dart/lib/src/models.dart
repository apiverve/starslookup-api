/// Response models for the Stars Lookup API.

/// API Response wrapper.
class StarslookupResponse {
  final String status;
  final dynamic error;
  final StarslookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  StarslookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory StarslookupResponse.fromJson(Map<String, dynamic> json) => StarslookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? StarslookupData.fromJson(json['data']) : null,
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

/// Response data for the Stars Lookup API.

class StarslookupData {
  String? starName;
  num? mass;
  num? diameter;
  num? galX;
  num? galY;
  num? galZ;
  num? dist;
  String? starType;
  num? temp;
  String? color;

  StarslookupData({
    this.starName,
    this.mass,
    this.diameter,
    this.galX,
    this.galY,
    this.galZ,
    this.dist,
    this.starType,
    this.temp,
    this.color,
  });

  factory StarslookupData.fromJson(Map<String, dynamic> json) => StarslookupData(
      starName: json['starName'],
      mass: json['mass'],
      diameter: json['diameter'],
      galX: json['galX'],
      galY: json['galY'],
      galZ: json['galZ'],
      dist: json['dist'],
      starType: json['starType'],
      temp: json['temp'],
      color: json['color'],
    );
}

class StarslookupRequest {
  String name;

  StarslookupRequest({
    required this.name,
  });

  Map<String, dynamic> toJson() => {
      'name': name,
    };
}
