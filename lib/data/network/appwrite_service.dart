import 'package:appwrite/appwrite.dart';
import 'package:dating_app/core/api/api_config.dart';

class AppwriteService {
  static final AppwriteService _instance = AppwriteService._internal();

  factory AppwriteService() => _instance;

  late final Client client;
  late final Account account;
  late final TablesDB tablesDB;

  AppwriteService._internal() {
    client = Client()
        .setEndpoint(ApiConfig.baseUrl)
        .setProject(ApiConfig.projectId);

    account = Account(client);
    tablesDB = TablesDB(client);
  }
}
