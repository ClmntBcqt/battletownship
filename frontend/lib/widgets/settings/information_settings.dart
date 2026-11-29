import 'package:battlemap/services/info_service.dart';
import 'package:battlemap/widgets/settings/setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class InformationSettings extends StatelessWidget {
  const new({
    super.key,
    required this.lastVersion,
    required this.appCanBeUpdated,
  });

  final String lastVersion;
  final bool appCanBeUpdated;

  @override
  Widget build(BuildContext context) {
    final infoService = context.read<InfoService>();
    return Column(
      spacing: 8,
      children: [
        SettingTile(
          onTap: () => context.push("/changelog"),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              appCanBeUpdated
                  ? Badge(
                      alignment: .topRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Text("Version"),
                      ),
                    )
                  : Text("Version"),
              Text(infoService.appVersion),
            ],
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
