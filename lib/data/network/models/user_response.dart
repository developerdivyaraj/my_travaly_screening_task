class UserResponse {
  UserResponse({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
  });

  final User? user;
  String? accessToken;
  final String? refreshToken;
  final String? tokenType;
  final int? expiresIn;

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      accessToken: json["accessToken"],
      refreshToken: json["refreshToken"],
      tokenType: json["tokenType"],
      expiresIn: json["expiresIn"],
    );
  }

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "accessToken": accessToken,
    "refreshToken": refreshToken,
    "tokenType": tokenType,
    "expiresIn": expiresIn,
  };

  @override
  String toString() {
    return "$user, $accessToken, $refreshToken, $tokenType, $expiresIn, ";
  }
}

class User {
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.passCode,
    required this.gender,
    required this.dateOfBirth,
    required this.language,
    required this.codeForReward,
    required this.totalPoint,
    required this.languageName,
    required this.roles,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.inquiryEmail,
    required this.redeemEmail,
  });

  final String? id;
  final String? name;
  final String? email;
  final dynamic passCode;
  final String? gender;
  final String? dateOfBirth;
  final String? language;
  final String? codeForReward;
  int? totalPoint;
  String? languageName;
  final List<String> roles;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final String? inquiryEmail;
  final String? redeemEmail;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["_id"],
      name: json["name"],
      email: json["email"],
      passCode: json["passCode"],
      gender: json["gender"],
      dateOfBirth: json["dateOfBirth"] ?? "",
      language: json["language"],
      codeForReward: json["code_for_reward"],
      totalPoint: json["total_point"],
      languageName: json["languageName"],
      roles: json["roles"] == null ? [] : List<String>.from(json["roles"]!.map((x) => x)),
      isActive: json["isActive"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      v: json["__v"],
      inquiryEmail: json["inquiryEmail"],
      redeemEmail: json["redeemEmail"],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "email": email,
    "passCode": passCode,
    "gender": gender,
    "dateOfBirth": dateOfBirth,
    "language": language,
    "codeForReward": codeForReward,
    "totalPoint": totalPoint,
    "languageName": languageName,
    "roles": roles.map((x) => x).toList(),
    "isActive": isActive,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
    "inquiryEmail": inquiryEmail,
    "redeemEmail": redeemEmail,
  };

  @override
  String toString() {
    return "$id, $name, $email, $passCode, $gender, $dateOfBirth, $language, $codeForReward, $totalPoint, $roles, $isActive, $createdAt, $updatedAt, $v, $inquiryEmail, $redeemEmail, ";
  }
}
