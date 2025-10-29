class RefreshTokenModel {
  RefreshTokenModel({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
  });

  final String? accessToken;
  final String? refreshToken;
  final String? tokenType;
  final int? expiresIn;

  factory RefreshTokenModel.fromJson(Map<String, dynamic> json){
    return RefreshTokenModel(
      accessToken: json["accessToken"],
      refreshToken: json["refreshToken"],
      tokenType: json["tokenType"],
      expiresIn: json["expiresIn"],
    );
  }

  Map<String, dynamic> toJson() => {
    "accessToken": accessToken,
    "refreshToken": refreshToken,
    "tokenType": tokenType,
    "expiresIn": expiresIn,
  };

  @override
  String toString(){
    return "$accessToken, $refreshToken, $tokenType, $expiresIn, ";
  }
}
