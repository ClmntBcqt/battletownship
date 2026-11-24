import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateDialog extends StatelessWidget {
  const new({super.key, this._isMandatory = false});

  final bool _isMandatory;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "L'application ${_isMandatory ? "a besoin d'" : "peut "}être mise à jour",
      ),
      content: Text(
        "Vous pouvez télécharger la dernière version de l'application sur GitHub.",
      ),
      actions: [
        if (!_isMandatory)
          OutlinedButton(
            onPressed: Navigator.of(context).pop,
            child: Text("Pas maintenant"),
          ),
        FilledButton.icon(
          onPressed: () => launchUrl(
            Uri.parse(
              "https://github.com/ClmntBcqt/battletownship/releases/latest",
            ),
          ),
          icon: Icon(Icons.open_in_new),
          label: Text("Mettre à jour"),
        ),
      ],
    );
  }
}
