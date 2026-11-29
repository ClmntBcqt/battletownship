import 'package:battlemap/services/info_service.dart';
import 'package:battlemap/services/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:battlemap/config/config.dart';
import 'package:battlemap/routes.dart';
import 'package:battlemap/services/api_client.dart';
import 'package:battlemap/services/auth_service.dart';
import 'package:battlemap/services/http_client.dart';
import 'package:battlemap/services/map_service.dart';
import 'package:battlemap/services/scans_service.dart';
import 'package:battlemap/services/township_service.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  AppConfig.validate();

  WidgetsFlutterBinding.ensureInitialized();

  final httpClient = await HttpClient.create(
    baseOptions: ApiClient.defaultOptions,
  );

  final apiClient = ApiClient(httpClient);

  final authService = AuthService(apiClient);

  final goRouter = getGoRouter(authService);

  final sharedPreferences = await SharedPreferencesWithCache.create(
    cacheOptions: SharedPreferencesWithCacheOptions(),
  );

  final packageInfo = await PackageInfo.fromPlatform();

  runApp(
    MyApp(
      authService: authService,
      mapService: MapService(apiClient),
      scanService: ScanService(apiClient),
      townshipService: TownshipService(),
      infoService: InfoService(apiClient),
      settingsService: SettingsService(sharedPreferences),
      router: goRouter,
      packageInfo: packageInfo,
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
    required this._settingsService,
    required this.router,
    required this._packageInfo,
  });

  final AuthService _authService;
  final MapService _mapService;
  final ScanService _scanService;
  final TownshipService _townshipService;
  final InfoService _infoService;
  final SettingsService _settingsService;

  final PackageInfo _packageInfo;

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _authService),
        ChangeNotifierProvider.value(value: _mapService),
        ChangeNotifierProvider.value(value: _scanService),
        Provider.value(value: _infoService),
        Provider.value(value: _townshipService),
        ChangeNotifierProvider.value(value: _settingsService),
        Provider.value(value: _packageInfo),
      ],
      child: Builder(
        builder: (context) {
          SettingsService settingsService = context.watch<SettingsService>();
          return MaterialApp.router(
            title: 'BattleMap',
            theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.indigo)),
            darkTheme: ThemeData(
              colorScheme: .fromSeed(
                seedColor: Colors.indigo,
                brightness: .dark,
              ),
            ),
            routerConfig: router,
            themeMode: settingsService.themeMode,
          );
        },
      ),
    );
  }
}
