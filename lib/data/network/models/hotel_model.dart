/// Hotel model for API responses
class HotelModel {
  String? propertyName;
  int? propertyStar;
  String? propertyImage;
  String? propertyCode;
  String? propertyType;
  PropertyPoliciesAndAmenities? propertyPoliciesAndAmmenities;
  PriceInfo? markedPrice;
  PriceInfo? staticPrice;
  GoogleReview? googleReview;
  String? propertyUrl;
  PropertyAddress? propertyAddress;

  // Legacy properties for backward compatibility
  String? get id => propertyCode;
  String? get name => propertyName;
  String? get image => propertyImage;
  double? get rating => googleReview?.data?.overallRating;
  double? get price => staticPrice?.amount;
  String? get city => propertyAddress?.city;
  String? get state => propertyAddress?.state;
  String? get country => propertyAddress?.country;
  String? get address => propertyAddress?.street;

  HotelModel({
    this.propertyName,
    this.propertyStar,
    this.propertyImage,
    this.propertyCode,
    this.propertyType,
    this.propertyPoliciesAndAmmenities,
    this.markedPrice,
    this.staticPrice,
    this.googleReview,
    this.propertyUrl,
    this.propertyAddress,
  });

  factory HotelModel.fromJson(Map<String, dynamic> json) => HotelModel(
        propertyName: json["propertyName"],
        propertyStar: json["propertyStar"],
        propertyImage: json["propertyImage"],
        propertyCode: json["propertyCode"],
        propertyType: json["propertyType"],
        propertyPoliciesAndAmmenities: json["propertyPoliciesAndAmmenities"] == null
            ? null
            : PropertyPoliciesAndAmenities.fromJson(json["propertyPoliciesAndAmmenities"]),
        markedPrice: json["markedPrice"] == null ? null : PriceInfo.fromJson(json["markedPrice"]),
        staticPrice: json["staticPrice"] == null ? null : PriceInfo.fromJson(json["staticPrice"]),
        googleReview: json["googleReview"] == null ? null : GoogleReview.fromJson(json["googleReview"]),
        propertyUrl: json["propertyUrl"],
        propertyAddress: json["propertyAddress"] == null ? null : PropertyAddress.fromJson(json["propertyAddress"]),
      );

  Map<String, dynamic> toJson() => {
        "propertyName": propertyName,
        "propertyStar": propertyStar,
        "propertyImage": propertyImage,
        "propertyCode": propertyCode,
        "propertyType": propertyType,
        "propertyPoliciesAndAmmenities": propertyPoliciesAndAmmenities?.toJson(),
        "markedPrice": markedPrice?.toJson(),
        "staticPrice": staticPrice?.toJson(),
        "googleReview": googleReview?.toJson(),
        "propertyUrl": propertyUrl,
        "propertyAddress": propertyAddress?.toJson(),
      };

  // Helper method to check if hotel matches search query
  bool matchesSearch(String query) {
    final lowerQuery = query.toLowerCase();
    return propertyName?.toLowerCase().contains(lowerQuery) == true ||
        propertyAddress?.city?.toLowerCase().contains(lowerQuery) == true ||
        propertyAddress?.state?.toLowerCase().contains(lowerQuery) == true ||
        propertyAddress?.country?.toLowerCase().contains(lowerQuery) == true;
  }

  // Get amenities as list of strings
  List<String>? get amenities {
    final policies = propertyPoliciesAndAmmenities?.data;
    if (policies == null) return null;
    
    final List<String> amens = [];
    if (policies.freeWifi ?? false) amens.add('WiFi');
    if (policies.petsAllowed ?? false) amens.add('Pets Allowed');
    if (policies.freeCancellation ?? false) amens.add('Free Cancellation');
    if (policies.payAtHotel ?? false) amens.add('Pay at Hotel');
    if (policies.suitableForChildren ?? false) amens.add('Child Friendly');
    
    return amens.isEmpty ? null : amens;
  }
}

class PropertyPoliciesAndAmenities {
  bool? present;
  PoliciesData? data;

  PropertyPoliciesAndAmenities({this.present, this.data});

  factory PropertyPoliciesAndAmenities.fromJson(Map<String, dynamic> json) => PropertyPoliciesAndAmenities(
        present: json["present"],
        data: json["data"] == null ? null : PoliciesData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "present": present,
        "data": data?.toJson(),
      };
}

class PoliciesData {
  String? cancelPolicy;
  String? refundPolicy;
  String? childPolicy;
  String? damagePolicy;
  String? propertyRestriction;
  bool? petsAllowed;
  bool? coupleFriendly;
  bool? suitableForChildren;
  bool? bachularsAllowed;
  bool? freeWifi;
  bool? freeCancellation;
  bool? payAtHotel;
  bool? payNow;
  String? lastUpdatedOn;

  PoliciesData({
    this.cancelPolicy,
    this.refundPolicy,
    this.childPolicy,
    this.damagePolicy,
    this.propertyRestriction,
    this.petsAllowed,
    this.coupleFriendly,
    this.suitableForChildren,
    this.bachularsAllowed,
    this.freeWifi,
    this.freeCancellation,
    this.payAtHotel,
    this.payNow,
    this.lastUpdatedOn,
  });

  factory PoliciesData.fromJson(Map<String, dynamic> json) => PoliciesData(
        cancelPolicy: json["cancelPolicy"],
        refundPolicy: json["refundPolicy"],
        childPolicy: json["childPolicy"],
        damagePolicy: json["damagePolicy"],
        propertyRestriction: json["propertyRestriction"],
        petsAllowed: json["petsAllowed"],
        coupleFriendly: json["coupleFriendly"],
        suitableForChildren: json["suitableForChildren"],
        bachularsAllowed: json["bachularsAllowed"],
        freeWifi: json["freeWifi"],
        freeCancellation: json["freeCancellation"],
        payAtHotel: json["payAtHotel"],
        payNow: json["payNow"],
        lastUpdatedOn: json["lastUpdatedOn"],
      );

  Map<String, dynamic> toJson() => {
        "cancelPolicy": cancelPolicy,
        "refundPolicy": refundPolicy,
        "childPolicy": childPolicy,
        "damagePolicy": damagePolicy,
        "propertyRestriction": propertyRestriction,
        "petsAllowed": petsAllowed,
        "coupleFriendly": coupleFriendly,
        "suitableForChildren": suitableForChildren,
        "bachularsAllowed": bachularsAllowed,
        "freeWifi": freeWifi,
        "freeCancellation": freeCancellation,
        "payAtHotel": payAtHotel,
        "payNow": payNow,
        "lastUpdatedOn": lastUpdatedOn,
      };
}

class PriceInfo {
  double? amount;
  String? displayAmount;
  String? currencyAmount;
  String? currencySymbol;

  PriceInfo({this.amount, this.displayAmount, this.currencyAmount, this.currencySymbol});

  factory PriceInfo.fromJson(Map<String, dynamic> json) => PriceInfo(
        amount: json["amount"]?.toDouble(),
        displayAmount: json["displayAmount"],
        currencyAmount: json["currencyAmount"],
        currencySymbol: json["currencySymbol"],
      );

  Map<String, dynamic> toJson() => {
        "amount": amount,
        "displayAmount": displayAmount,
        "currencyAmount": currencyAmount,
        "currencySymbol": currencySymbol,
      };
}

class GoogleReview {
  bool? reviewPresent;
  ReviewData? data;

  GoogleReview({this.reviewPresent, this.data});

  factory GoogleReview.fromJson(Map<String, dynamic> json) => GoogleReview(
        reviewPresent: json["reviewPresent"],
        data: json["data"] == null ? null : ReviewData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "reviewPresent": reviewPresent,
        "data": data?.toJson(),
      };
}

class ReviewData {
  double? overallRating;
  int? totalUserRating;
  int? withoutDecimal;

  ReviewData({this.overallRating, this.totalUserRating, this.withoutDecimal});

  factory ReviewData.fromJson(Map<String, dynamic> json) => ReviewData(
        overallRating: json["overallRating"]?.toDouble(),
        totalUserRating: json["totalUserRating"],
        withoutDecimal: json["withoutDecimal"],
      );

  Map<String, dynamic> toJson() => {
        "overallRating": overallRating,
        "totalUserRating": totalUserRating,
        "withoutDecimal": withoutDecimal,
      };
}

class PropertyAddress {
  String? street;
  String? city;
  String? state;
  String? country;
  String? zipcode;
  String? mapAddress;
  double? latitude;
  double? longitude;

  PropertyAddress({
    this.street,
    this.city,
    this.state,
    this.country,
    this.zipcode,
    this.mapAddress,
    this.latitude,
    this.longitude,
  });

  factory PropertyAddress.fromJson(Map<String, dynamic> json) => PropertyAddress(
        street: json["street"],
        city: json["city"],
        state: json["state"],
        country: json["country"],
        zipcode: json["zipcode"],
        mapAddress: json["map_address"],
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "street": street,
        "city": city,
        "state": state,
        "country": country,
        "zipcode": zipcode,
        "map_address": mapAddress,
        "latitude": latitude,
        "longitude": longitude,
      };
}

/// Hotel response model for pagination
class HotelListResponse {
  List<HotelModel>? hotels;
  int? totalCount;
  int? currentPage;
  int? totalPages;
  int? limit;

  HotelListResponse({
    this.hotels,
    this.totalCount,
    this.currentPage,
    this.totalPages,
    this.limit,
  });

  factory HotelListResponse.fromJson(Map<String, dynamic> json) => HotelListResponse(
        hotels: json["data"] == null
            ? []
            : List<HotelModel>.from(json["data"].map((x) => HotelModel.fromJson(x))),
        totalCount: json["totalCount"],
        currentPage: json["currentPage"],
        totalPages: json["totalPages"],
        limit: json["limit"],
      );

  Map<String, dynamic> toJson() => {
        "data": hotels == null ? [] : List<dynamic>.from(hotels!.map((x) => x.toJson())),
        "totalCount": totalCount,
        "currentPage": currentPage,
        "totalPages": totalPages,
        "limit": limit,
      };
}
