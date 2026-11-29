import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class ChangelogPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ChangelogPage> createState() => _ChangelogPageState();
}

class _ChangelogPageState extends State<ChangelogPage> {
  late Future<String> markdownContent;

  @override
  void initState() {
    super.initState();

    markdownContent = rootBundle.loadString("assets/CHANGELOG.md");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nouveautés")),
      body: SafeArea(
        minimum: .symmetric(horizontal: 16),
        child: FutureBuilder(
          future: markdownContent,
          builder: (_, snapshot) => snapshot.hasData
              ? Markdown(data: snapshot.data!)
              : CircularProgressIndicator(),
        ),
      ),
    );
  }
}
