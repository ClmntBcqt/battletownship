import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MapAttribution extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(8),
      decoration: BoxDecoration(
        borderRadius: .only(bottomLeft: .circular(8)),
        color: Colors.white.withValues(alpha: 0.6),
      ),
      child: RichText(
        text: TextSpan(
          text: "Map data from ",
          style: TextStyle(color: Colors.black),
          children: [
            TextSpan(
              text: "OpenStreetMap",
              recognizer: TapGestureRecognizer()
                ..onTap = () =>
                    launchUrl(Uri.parse("openstreetmap.org/copyright")),
              style: TextStyle(color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
