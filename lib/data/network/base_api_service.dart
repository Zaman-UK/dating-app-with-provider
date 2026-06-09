abstract class BaseApiServices {
  /// GET request
  Future<dynamic> getApi(
      String url, {
        Map<String, String>? headers,
      });

  /// POST request
  Future<dynamic> postApi(
      String url,
      dynamic body, {
        Map<String, String>? headers,
      });

  /// PUT request
  Future<dynamic> putApi(
      String url,
      dynamic body, {
        Map<String, String>? headers,
      });

  /// PATCH request
  Future<dynamic> patchApi(
      String url,
      dynamic body, {
        Map<String, String>? headers,
      });

  /// DELETE request
  Future<dynamic> deleteApi(
      String url, {
        Map<String, String>? headers,
      });
}
