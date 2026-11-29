import 'package:battlemap/services/info_service.dart';
import 'package:battlemap/widgets/settings/general_settings.dart';
import 'package:battlemap/widgets/settings/information_settings.dart';
import 'package:flutter/material.dart';
import 'package:battlemap/dtos/user_infos.dart';
import 'package:battlemap/services/auth_service.dart';
import 'package:battlemap/widgets/settings/user_settings.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late Future<(UserInfos userInfos, String lastVersion, bool appCanBeUpdated)>
  _future;

  @override
  void initState() {
    super.initState();

    _future = _initializeFuture();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: .all(16),
      child: FutureBuilder(
        future: _future,
        builder: (_, snapshot) {
          if (snapshot.hasData) {
            return Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                Column(
                  children: [
                    UserSettings(userInfos: snapshot.data!.$1),
                    Divider(height: 16),
                    GeneralSettings(),
                  ],
                ),
                Column(
                  children: [
                    Divider(height: 16),
                    InformationSettings(
                      lastVersion: snapshot.data!.$2,
                      appCanBeUpdated: snapshot.data!.$3,
                    ),
                  ],
                ),
              ],
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Future<(UserInfos, String, bool)> _initializeFuture() async {
    final authService = context.read<AuthService>();
    final infoService = context.read<InfoService>();

    return (
      await authService.userInfo,
      await infoService.lastVersion,
      await infoService.appCanBeUpdated,
    );
  }
}
