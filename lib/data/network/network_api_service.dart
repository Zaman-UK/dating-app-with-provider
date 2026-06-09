import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../exceptions/exceptions.dart';
import 'base_api_service.dart';

class NetworkApiService extends BaseApiServices {
  static const int _timeout = 15;

  // ================= GET =================
  @override
  Future<dynamic> getApi(String url, {Map<String, String>? headers}) async {
    try {
      final response = await http
          .get(Uri.parse(url), headers: headers)
          .timeout(const Duration(seconds: _timeout));
      return _handleResponse(response.statusCode, response.body);
    } on SocketException {
      throw FetchDataException('No internet connection');
    }
  }

  // ================= POST =================
  @override
  Future<dynamic> postApi(
    String url,
    dynamic body, {
    Map<String, String>? headers,
  }) async {
    try {
      final response = await http
          .post(Uri.parse(url), headers: headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: _timeout));
      return _handleResponse(response.statusCode, response.body);
    } on SocketException {
      throw FetchDataException('No internet connection');
    }
  }

  // ================= NEW: POST MULTIPART =================
  Future<dynamic> postMultipart(
    String url,
    Map<String, String> fields,
    List<http.MultipartFile> files, {
    Map<String, String>? headers,
  }) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse(url));
      if (headers != null) request.headers.addAll(headers);
      request.fields.addAll(fields);
      request.files.addAll(files);

      final streamedResponse = await request.send();
      final responseString = await streamedResponse.stream.bytesToString();

      // Reuse single statusCode handler
      return _handleResponse(streamedResponse.statusCode, responseString);
    } on SocketException {
      throw FetchDataException('No internet connection');
    }
  }

  // ================= SINGLE STATUS CODE HANDLER =================
  dynamic _handleResponse(int statusCode, String responseBody) {
    switch (statusCode) {
      case 200:
      case 201:
        return responseBody.isNotEmpty ? jsonDecode(responseBody) : null;
      case 400:
        throw BadRequestException(responseBody);
      case 403:
        throw UnAuthorizedException(responseBody);
      case 404:
        throw FetchDataException('Resource not found: $responseBody');
      default:
        throw FetchDataException(
          'Error occurred with status code $statusCode: $responseBody',
        );
    }
  }

  // ================= PUT / PATCH / DELETE =================
  @override
  Future<dynamic> putApi(
    String url,
    dynamic body, {
    Map<String, String>? headers,
  }) => throw UnimplementedError();

  @override
  Future<dynamic> patchApi(
    String url,
    dynamic body, {
    Map<String, String>? headers,
  }) => throw UnimplementedError();

  @override
  Future<dynamic> deleteApi(String url, {Map<String, String>? headers}) =>
      throw UnimplementedError();
}
