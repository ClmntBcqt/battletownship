import 'package:flutter/material.dart';
import 'package:battlemap/dtos/user_infos.dart';
import 'package:battlemap/widgets/settings/setting_tile.dart';
import 'package:go_router/go_router.dart';

class UserSettings extends StatelessWidget {
  const new({super.key, required this._userInfos});

  final UserInfos _userInfos;

  @override
  Widget build(BuildContext context) {
    return SettingTile(
      onTap: () => context.push("/settings/user"),
      icon: CircleAvatar(child: Icon(Icons.person)),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            _userInfos.username,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(_userInfos.email),
        ],
      ),
    );
  }
}
