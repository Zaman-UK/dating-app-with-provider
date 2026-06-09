import 'package:dating_app/core/identifiers/response_identifiers/country_res_identifiers.dart';

class CountryResponseModel {
  final String name;
  final String code;
  final String flagUrl;

  CountryResponseModel({
    required this.name,
    required this.code,
    required this.flagUrl,
  });

  factory CountryResponseModel.fromJson(Map<String, dynamic> dataMap) {
    return CountryResponseModel(
      name: dataMap[CountryResponseIdentifiers.name] as String? ?? '',
      code: dataMap[CountryResponseIdentifiers.code] as String? ?? '',
      flagUrl: dataMap[CountryResponseIdentifiers.flagUrl] as String? ?? '',
    );
  }
}
