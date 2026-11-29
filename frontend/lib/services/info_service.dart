import 'package:battlemap/services/api_client.dart';
import 'package:package_info_plus/package_info_plus.dart';

class InfoService(this._apiClient, this._packageInfo) {
  final ApiClient _apiClient;
  final PackageInfo _packageInfo;

  String get appVersion => _packageInfo.version;

  String? _lastVersion;
  Future<String> get lastVersion async =>
      _lastVersion ?? (_lastVersion = await _apiClient.getVersion());

  Future<bool> get appCanBeUpdated async =>
      _isVersionInferior(appVersion, await lastVersion);

  bool _isVersionInferior(String v1, String v2) =>
      v1.split('.').fold(0, (total, current) => total + int.parse(current)) <
      v2.split('.').fold(0, (total, current) => total + int.parse(current));
}
