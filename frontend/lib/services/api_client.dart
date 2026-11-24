import 'package:dio/dio.dart';
import 'package:battlemap/config/config.dart';
import 'package:battlemap/dtos/create_scan_request.dart';
import 'package:battlemap/dtos/login_request.dart';
import 'package:battlemap/dtos/register_request.dart';
import 'package:battlemap/dtos/scan.dart';
import 'package:battlemap/dtos/township.dart';
import 'package:battlemap/dtos/update_user_request.dart';
import 'package:battlemap/dtos/user_infos.dart';
import 'package:battlemap/services/http_client.dart';

class ApiClient {
  static final defaultOptions = BaseOptions(
    baseUrl: AppConfig.backendUrl,
    contentType: 'application/json',
  );

  HttpClient httpClient;

  ApiClient(this.httpClient);

  Future<List<TownshipDto>> getAllTownships() async {
    final response = await httpClient.get("/map");

    return (response.data as List)
        .map((json) => TownshipDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> addScan(CreateScanRequest request) async {
    await httpClient.post("/scans", request);
  }

  Future<void> register(RegisterRequest request) async {
    await httpClient.post("/auth/register", request);
  }

  Future<void> login(LoginRequest request) async {
    await httpClient.post("/auth/login", request);
  }

  Future<UserInfos> getUserInfos() async {
    final response = await httpClient.get("/auth/me");

    return UserInfos.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> reportScan(String scanId) async =>
      await httpClient.post("/report/$scanId", null);

  Future<List<ScanDto>> getMyScans() async {
    var response = await httpClient.get("/scans/me");

    return (response.data as List)
        .map((json) => ScanDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> deleteScans(List<String> scanIds) async {
    await httpClient.delete("/scans", scanIds);
  }

  Future<void> updateUser(UpdateUserRequest request) async =>
      await httpClient.patch("/auth/me", request);

  Future<String> getVersion() async {
    var response = await httpClient.get("/info/version");
    return response.data;
  }
}
