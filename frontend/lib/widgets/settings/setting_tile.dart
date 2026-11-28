import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingTile extends StatelessWidget {
  const new({super.key, required this.child, this.route, this.icon});

  final Widget child;
  final String? route;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: .circular(16),
      onTap: route != null ? () => context.push(route!) : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 16,
          children: [
            ?icon,
            Expanded(child: child),
            if (route != null) Icon(Icons.keyboard_arrow_right, size: 32),
          ],
        ),
      ),
    );
  }
}
