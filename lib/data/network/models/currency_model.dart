class CurrencyModel {
  final String currencyCode;
  final String currencyName;
  final String currencySymbol;

  CurrencyModel({
    required this.currencyCode,
    required this.currencyName,
    required this.currencySymbol,
  });

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    return CurrencyModel(
      currencyCode: json['currencyCode'] ?? '',
      currencyName: json['currencyName'] ?? '',
      currencySymbol: json['currencySymbol'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currencyCode': currencyCode,
      'currencyName': currencyName,
      'currencySymbol': currencySymbol,
    };
  }

  @override
  String toString() => currencyCode;
}