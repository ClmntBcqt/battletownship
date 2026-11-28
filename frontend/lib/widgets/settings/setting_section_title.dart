import 'package:flutter/material.dart';

class SettingSection extends StatelessWidget {
  const new({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: 8,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineLarge!),

        ...children,
      ],
    );
  }
}
