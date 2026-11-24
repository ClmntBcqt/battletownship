import 'package:battlemap/services/api_client.dart';

class InfoService(this._apiClient) {
  final ApiClient _apiClient;

  Future<String> getVersionNumber() => _apiClient.getVersion();
}
