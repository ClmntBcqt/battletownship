import 'package:battlemap/services/info_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ChangelogPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ChangelogPage> createState() => _ChangelogPageState();
}

class _ChangelogPageState extends State<ChangelogPage> {
  late Future<
    (String markdownContent, String lastVersion, bool appCanBeUpdated)
  >
  _future;

  @override
  void initState() {
    super.initState();

    _future = _initializeFuture();
  }

  @override
  Widget build(BuildContext context) {
    final appVersion = context.read<InfoService>().appVersion;
    return Scaffold(
      appBar: AppBar(title: Text("Nouveautés")),
      body: SafeArea(
        minimum: .symmetric(horizontal: 16),
        child: FutureBuilder(
          future: _future,
          builder: (_, snapshot) => snapshot.hasData
              ? Column(
                  crossAxisAlignment: .start,
                  children: [
                    DefaultTextStyle(
                      style: Theme.of(context).textTheme.bodyLarge!,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text("Version de l'application    "),
                                  Text("Dernière version disponible    "),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Text(":    $appVersion"),
                                  Text(":    ${snapshot.data!.$2}"),
                                ],
                              ),
                            ],
                          ),
                          if (snapshot.data!.$3)
                            FilledButton.icon(
                              onPressed: () => launchUrl(
                                Uri.parse(
                                  "https://github.com/ClmntBcqt/battletownship/releases/latest",
                                ),
                              ),
                              label: Text("Mettre à jour"),
                              icon: Icon(Icons.open_in_new),
                            ),
                        ],
                      ),
                    ),
                    Divider(),
                    Expanded(child: Markdown(data: snapshot.data!.$1)),
                  ],
                )
              : CircularProgressIndicator(),
        ),
      ),
    );
  }

  Future<(String, String, bool)> _initializeFuture() async {
    final infoService = context.read<InfoService>();

    return (
      await rootBundle.loadString("assets/CHANGELOG.md"),
      await infoService.lastVersion,
      await infoService.appCanBeUpdated,
    );
  }
}
