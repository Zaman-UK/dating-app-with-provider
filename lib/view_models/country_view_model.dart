// import '../../data/network/network_api_service.dart';
//
// import '../core/api/api_end_points.dart';
// import '../core/api/api_headers.dart';
// import 'base_view_model.dart';
//
// class CountriesViewModel extends BaseViewModel {
//   final NetworkApiService _apiService = NetworkApiService();
//
//   List<dynamic> _countries = [];
//   List<dynamic> get countries => _countries;
//
//   Future<void> fetchCountries() async {
//     setLoading(true);
//     clearError();
//
//     try {
//       _countries = await _apiService.getApi(
//         ApiEndPoints.countries,
//         headers: ApiHeaders.basic(),
//       );
//     } catch (e) {
//       setError(e.toString());
//     } finally {
//       setLoading(false);
//     }
//   }
// }
