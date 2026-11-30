/// Response models for the SSL Certificate Checker API.

/// API Response wrapper.
class SslcheckerResponse {
  final String status;
  final dynamic error;
  final SslcheckerData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SslcheckerResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SslcheckerResponse.fromJson(Map<String, dynamic> json) => SslcheckerResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SslcheckerData.fromJson(json['data']) : null,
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

/// Response data for the SSL Certificate Checker API.

class SslcheckerData {
  SslcheckerDataSubject? subject;
  SslcheckerDataIssuer? issuer;
  String? subjectaltname;
  SslcheckerDataInfoaccess? infoAccess;
  bool? ca;
  num? bits;
  String? validFrom;
  String? validTo;
  String? serialNumber;
  String? domain;
  bool? isExpired;
  bool? isValid;
  num? daysUntilExpiry;
  bool? isExpiringSoon;
  bool? isSelfSigned;
  String? protocol;
  String? cipher;
  bool? isTrusted;
  dynamic trustError;
  bool? hostnameMatches;
  List<SslcheckerDataChainItem>? chain;
  String? keyType;
  String? signatureAlgorithm;
  bool? hasEmbeddedSCTs;
  bool? ocspStapled;
  SslcheckerDataHsts? hsts;

  SslcheckerData({
    this.subject,
    this.issuer,
    this.subjectaltname,
    this.infoAccess,
    this.ca,
    this.bits,
    this.validFrom,
    this.validTo,
    this.serialNumber,
    this.domain,
    this.isExpired,
    this.isValid,
    this.daysUntilExpiry,
    this.isExpiringSoon,
    this.isSelfSigned,
    this.protocol,
    this.cipher,
    this.isTrusted,
    this.trustError,
    this.hostnameMatches,
    this.chain,
    this.keyType,
    this.signatureAlgorithm,
    this.hasEmbeddedSCTs,
    this.ocspStapled,
    this.hsts,
  });

  factory SslcheckerData.fromJson(Map<String, dynamic> json) => SslcheckerData(
      subject: json['subject'] != null ? SslcheckerDataSubject.fromJson(json['subject']) : null,
      issuer: json['issuer'] != null ? SslcheckerDataIssuer.fromJson(json['issuer']) : null,
      subjectaltname: json['subjectaltname'],
      infoAccess: json['infoAccess'] != null ? SslcheckerDataInfoaccess.fromJson(json['infoAccess']) : null,
      ca: json['ca'],
      bits: json['bits'],
      validFrom: json['valid_from'],
      validTo: json['valid_to'],
      serialNumber: json['serialNumber'],
      domain: json['domain'],
      isExpired: json['isExpired'],
      isValid: json['isValid'],
      daysUntilExpiry: json['daysUntilExpiry'],
      isExpiringSoon: json['isExpiringSoon'],
      isSelfSigned: json['isSelfSigned'],
      protocol: json['protocol'],
      cipher: json['cipher'],
      isTrusted: json['isTrusted'],
      trustError: json['trustError'],
      hostnameMatches: json['hostnameMatches'],
      chain: (json['chain'] as List?)?.map((e) => SslcheckerDataChainItem.fromJson(e)).toList(),
      keyType: json['keyType'],
      signatureAlgorithm: json['signatureAlgorithm'],
      hasEmbeddedSCTs: json['hasEmbeddedSCTs'],
      ocspStapled: json['ocspStapled'],
      hsts: json['hsts'] != null ? SslcheckerDataHsts.fromJson(json['hsts']) : null,
    );
}

class SslcheckerDataSubject {
  String? C;
  String? ST;
  String? O;
  String? CN;

  SslcheckerDataSubject({
    this.C,
    this.ST,
    this.O,
    this.CN,
  });

  factory SslcheckerDataSubject.fromJson(Map<String, dynamic> json) => SslcheckerDataSubject(
      C: json['C'],
      ST: json['ST'],
      O: json['O'],
      CN: json['CN'],
    );
}

class SslcheckerDataIssuer {
  String? C;
  String? O;
  String? CN;

  SslcheckerDataIssuer({
    this.C,
    this.O,
    this.CN,
  });

  factory SslcheckerDataIssuer.fromJson(Map<String, dynamic> json) => SslcheckerDataIssuer(
      C: json['C'],
      O: json['O'],
      CN: json['CN'],
    );
}

class SslcheckerDataInfoaccess {
  List<String>? cAIssuersURI;
  List<String>? oCSPURI;

  SslcheckerDataInfoaccess({
    this.cAIssuersURI,
    this.oCSPURI,
  });

  factory SslcheckerDataInfoaccess.fromJson(Map<String, dynamic> json) => SslcheckerDataInfoaccess(
      cAIssuersURI: (json['CA Issuers - URI'] as List?)?.cast<String>(),
      oCSPURI: (json['OCSP - URI'] as List?)?.cast<String>(),
    );
}

class SslcheckerDataChainItem {
  String? subject;
  String? issuer;
  String? validTo;
  bool? isCA;

  SslcheckerDataChainItem({
    this.subject,
    this.issuer,
    this.validTo,
    this.isCA,
  });

  factory SslcheckerDataChainItem.fromJson(Map<String, dynamic> json) => SslcheckerDataChainItem(
      subject: json['subject'],
      issuer: json['issuer'],
      validTo: json['validTo'],
      isCA: json['isCA'],
    );
}

class SslcheckerDataHsts {
  bool? present;
  num? maxAge;
  bool? includeSubDomains;
  bool? preload;

  SslcheckerDataHsts({
    this.present,
    this.maxAge,
    this.includeSubDomains,
    this.preload,
  });

  factory SslcheckerDataHsts.fromJson(Map<String, dynamic> json) => SslcheckerDataHsts(
      present: json['present'],
      maxAge: json['maxAge'],
      includeSubDomains: json['includeSubDomains'],
      preload: json['preload'],
    );
}

class SslcheckerRequest {
  String domain;

  SslcheckerRequest({
    required this.domain,
  });

  Map<String, dynamic> toJson() => {
      'domain': domain,
    };
}
