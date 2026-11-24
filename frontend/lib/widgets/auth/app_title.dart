import 'package:flutter/material.dart';

class AppTitle extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: .center,
        spacing: 8,
        children: [
          Text(
            "Battlemap",
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontWeight: .bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          Icon(
            Icons.travel_explore,
            size: 60,
            color: Theme.of(context).colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
