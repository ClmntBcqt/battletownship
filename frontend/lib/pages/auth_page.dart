import 'package:battlemap/services/info_service.dart';
import 'package:battlemap/widgets/auth/app_title.dart';
import 'package:battlemap/widgets/auth/update_dialog.dart';
import 'package:flutter/material.dart';
import 'package:battlemap/services/auth_service.dart';
import 'package:battlemap/widgets/auth/auth_form.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

class AuthPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late final Future<
    (bool isAuthenticated, String lastVersion, PackageInfo packageInfo)
  >
  _future;

  @override
  void initState() {
    super.initState();

    _future = _initializeFuture();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final appVersion = (await _future).$3.version;
      final lastVersion = (await _future).$2;
      await _checkVersion(lastVersion, appVersion);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerLowest,
        ),
        padding: EdgeInsets.all(32),
        child: FutureBuilder(
          future: _future,
          builder: (context, asyncSnapshot) {
            if (!asyncSnapshot.hasData) {
              return Center(child: CircularProgressIndicator());
            } else {
              final isAuthenticated = asyncSnapshot.data!.$1;

              if (!isAuthenticated) {
                return Column(
                  mainAxisAlignment: .spaceAround,
                  children: [
                    Expanded(flex: 10, child: AppTitle()),
                    Expanded(flex: 15, child: AuthForm()),
                  ],
                );
              } else {
                context.go("/app/map");
                return Placeholder();
              }
            }
          },
        ),
      ),
    );
  }

  Future<(bool isAuthenticated, String lastVersion, PackageInfo packageInfo)>
  _initializeFuture() async {
    final authService = context.read<AuthService>();
    final infoService = context.read<InfoService>();
    return (
      await authService.isAuthenticated,
      await infoService.getVersionNumber(),
      await PackageInfo.fromPlatform(),
    );
  }

  Future<void> _checkVersion(String lastVersion, String appVersion) async {
    var lastVersionNumbers = lastVersion
        .split(".")
        .map((n) => int.parse(n))
        .toList();

    var appVersionNumbers = appVersion
        .split(".")
        .map((n) => int.parse(n))
        .toList();

    if (appVersionNumbers[0] < lastVersionNumbers[0]) {
      return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (_) => UpdateDialog(isMandatory: true),
      );
    } else if (appVersionNumbers[1] < lastVersionNumbers[1] ||
        appVersionNumbers[2] < lastVersionNumbers[2]) {
      return showDialog(context: context, builder: (_) => UpdateDialog());
    }
  }
}
