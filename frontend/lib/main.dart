import 'package:battlemap/services/info_service.dart';
import 'package:flutter/material.dart';
import 'package:battlemap/config/config.dart';
import 'package:battlemap/routes.dart';
import 'package:battlemap/services/api_client.dart';
import 'package:battlemap/services/auth_service.dart';
import 'package:battlemap/services/http_client.dart';
import 'package:battlemap/services/map_service.dart';
import 'package:battlemap/services/scans_service.dart';
import 'package:battlemap/services/township_service.dart';
import 'package:provider/provider.dart';

void main() async {
  AppConfig.validate();

  WidgetsFlutterBinding.ensureInitialized();

  final httpClient = await HttpClient.create(
    baseOptions: ApiClient.defaultOptions,
  );

  final apiClient = ApiClient(httpClient);

  runApp(
    MyApp(
      authService: AuthService(apiClient),
      mapService: MapService(apiClient),
      scanService: ScanService(apiClient),
      townshipService: TownshipService(),
      infoService: InfoService(apiClient),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this._authService,
    required this._mapService,
    required this._scanService,
    required this._townshipService,
    required this._infoService,
  });

  final AuthService _authService;
  final MapService _mapService;
  final ScanService _scanService;
  final TownshipService _townshipService;
  final InfoService _infoService;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _authService),
        ChangeNotifierProvider.value(value: _mapService),
        ChangeNotifierProvider.value(value: _scanService),
        Provider.value(value: _infoService),
        Provider.value(value: _townshipService),
      ],
      child: MaterialApp.router(
        title: 'BattleMap',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        routerConfig: getGoRouter(_authService),
      ),
    );
  }
}
