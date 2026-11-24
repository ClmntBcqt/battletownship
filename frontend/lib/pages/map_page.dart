import 'package:flutter/material.dart';
import 'package:battlemap/widgets/help/help_button.dart';
import 'package:battlemap/widgets/map/map.dart';

class MapPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        MapWidget(),
        SafeArea(child: HelpButton()),
      ],
    );
  }
}
