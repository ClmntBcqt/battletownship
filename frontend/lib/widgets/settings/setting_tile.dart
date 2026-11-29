import 'package:flutter/material.dart';

class SettingTile extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    this.onTap,
    this.icon,
    this.endingIcon = const Icon(Icons.arrow_right),
  });

  final Widget child;
  final Function()? onTap;
  final Widget? icon;
  final Widget endingIcon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: .circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          spacing: 16,
          children: [
            ?icon,
            Expanded(child: child),
            if (onTap != null) endingIcon,
          ],
        ),
      ),
    );
  }
}
