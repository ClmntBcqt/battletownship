import 'package:battlemap/widgets/settings/general_settings.dart';
import 'package:battlemap/widgets/settings/information_settings.dart';
import 'package:flutter/material.dart';
import 'package:battlemap/dtos/user_infos.dart';
import 'package:battlemap/services/auth_service.dart';
import 'package:battlemap/widgets/settings/user_settings.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final userInfos = context.read<AuthService>().userInfo;
    return SafeArea(
      minimum: .all(16),
      child: FutureBuilder<UserInfos>(
        future: userInfos,
        builder: (_, snapshot) {
          if (snapshot.hasData) {
            return Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                Column(
                  children: [
                    UserSettings(userInfos: snapshot.data!),
                    Divider(height: 16),
                    GeneralSettings(),
                  ],
                ),
                Column(children: [Divider(height: 16), InformationSettings()]),
              ],
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
