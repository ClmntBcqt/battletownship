import 'package:battlemap/services/info_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Navbar extends StatefulWidget {
  const new({
    super.key,
    required this.navIndex,
    required this.onDestinationSelected,
  });

  final int navIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  late final Future<bool> _appCanBeUpdated;

  @override
  void initState() {
    super.initState();

    _appCanBeUpdated = context.read<InfoService>().appCanBeUpdated;
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      destinations: [
        NavigationDestination(icon: Icon(Icons.map_outlined), label: "Carte"),
        NavigationDestination(icon: Icon(Icons.list), label: "Scans"),
        NavigationDestination(
          icon: FutureBuilder(
            future: _appCanBeUpdated,
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.data == true) {
                return Badge(child: Icon(Icons.settings));
              }
              return Icon(Icons.settings);
            },
          ),
          label: "Paramètres",
        ),
      ],
      selectedIndex: widget.navIndex,
      onDestinationSelected: widget.onDestinationSelected,
    );
  }
}
