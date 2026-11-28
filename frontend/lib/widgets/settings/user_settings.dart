import 'package:flutter/material.dart';
import 'package:battlemap/dtos/user_infos.dart';
import 'package:battlemap/widgets/settings/setting_section_title.dart';
import 'package:battlemap/widgets/settings/setting_tile.dart';

class UserSettings extends StatelessWidget {
  const new({super.key, required this._userInfos});

  final UserInfos _userInfos;

  @override
  Widget build(BuildContext context) {
    return SettingSection(
      title: "Compte",
      children: [
        SettingTile(
          route: "/settings/user",
          icon: CircleAvatar(child: Icon(Icons.person)),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                _userInfos.username,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                _userInfos.email,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
