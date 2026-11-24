import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:battlemap/dtos/create_scan_request.dart';
import 'package:battlemap/dtos/township.dart';
import 'package:battlemap/services/api_client.dart';

class MapService extends ChangeNotifier {
  final ApiClient _apiClient;

  MapService(this._apiClient);

  List<TownshipDto> _townships = [];
  List<TownshipDto> get townships => _townships;

  Future<void> fetchTownships() async {
    _townships = await _apiClient.getAllTownships();

    notifyListeners();
  }

  Future<void> addScan(String inseeCode, Uint8List picture) async {
    await _apiClient.addScan(
      CreateScanRequest(inseeCode: inseeCode, picture: picture),
    );

    await fetchTownships();
  }

  Future<void> reportScan(String scanId) => _apiClient.reportScan(scanId);
}
