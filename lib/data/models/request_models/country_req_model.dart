import 'package:dating_app/core/identifiers/request_identifiers/country_req_identifiers.dart';

class CountryRequestModel {
  final String? name;
  final String? code;
  final String? flagUrl;

  CountryRequestModel({this.name, this.code, this.flagUrl});

  Map<String, dynamic> toJson() => {
    CountryRequestIdentifiers.name: name ?? '',
    CountryRequestIdentifiers.code: code ?? '',
    CountryRequestIdentifiers.flagUrl: flagUrl ?? '',
  };
}
