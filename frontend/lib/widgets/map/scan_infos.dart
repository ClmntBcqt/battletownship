import 'package:flutter/material.dart';
import 'package:battlemap/dtos/township.dart';
import 'package:battlemap/services/map_service.dart';
import 'package:battlemap/widgets/shared/eb10_sign.dart';
import 'package:intl4x/datetime_format.dart';
import 'package:provider/provider.dart';

class ScanInfos extends StatelessWidget {
  const new({super.key, required this._township});

  final TownshipDto _township;

  TextSpan get _formatAuthor => TextSpan(
    text: "Scanné par ",
    children: [
      TextSpan(
        text: _township.username,
        style: TextStyle(fontWeight: .w600),
      ),
    ],
  );
  TextSpan get _formatScanDate => TextSpan(
    text: DateTimeFormat.yearMonthDayTime(
      locale: .parse("fr-FR"),
      timePrecision: .second,
      length: .medium,
    ).format(_township.createdAt),
  );

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Align(
        alignment: .center,
        child: EB10Sign(text: _township.name),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Align(
            alignment: AlignmentGeometry.centerStart,
            child: Text.rich(
              TextSpan(
                children: [
                  _formatAuthor,
                  TextSpan(text: "\n"),
                  _formatScanDate,
                ],
              ),
            ),
          ),
          ClipRRect(
            borderRadius: .circular(16),
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 10,
              child: SizedBox(
                width: 300,
                height: 225,
                child: Image.memory(_township.picture, fit: .cover),
              ),
            ),
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () async => await _confirmReport(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.errorContainer,
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          child: Text("Signaler"),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text("Ok"),
        ),
      ],
    );
  }

  Future<void> _confirmReport(BuildContext context) async {
    final service = context.read<MapService>();

    final confirmed = await _showReportConfirmationPopup(context);

    if (!context.mounted) return;
    if (confirmed) {
      await service.reportScan(_township.scanId);
    }
  }

  Future<bool> _showReportConfirmationPopup(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Êtes-vous sûr ?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text("Annuler"),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text("Confirmer"),
            ),
          ],
        ),
      ) ??
      false;
}
