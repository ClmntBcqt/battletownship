import 'package:battlemap/widgets/settings/setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class InformationSettings extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final packageInfo = context.read<PackageInfo>();
    return Column(
      spacing: 8,
      children: [
        SettingTile(
          onTap: () => context.push("/changelog"),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [Text("Version"), Text(packageInfo.version)],
          ),
        ),
        SettingTile(
          onTap: () => showLicensePage(context: context),
          child: Text("Licenses"),
        ),
        SettingTile(
          endingIcon: Icon(Icons.open_in_new),
          onTap: () => launchUrl(
            Uri.parse("https://github.com/ClmntBcqt/battletownship"),
          ),
          child: Text("GitHub"),
        ),
      ],
    );
  }
}
