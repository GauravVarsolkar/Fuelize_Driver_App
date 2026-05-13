import 'package:flutter/material.dart';
import '../../domain/entities/dispenser_report.dart';
import '../../../../i18n/translated_widgets.dart';

class DispenserReportCard extends StatelessWidget {
  final DispenserReport dispenserReport;
  const DispenserReportCard({Key? key, required this.dispenserReport}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: TranslatedText(
              "Dispenser Report",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TranslatedText("Dispenser",
                  style: Theme.of(context).textTheme.titleMedium),
              TranslatedText(
                dispenserReport.dispenserName,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TranslatedText("Asset",
                  style: Theme.of(context).textTheme.titleMedium),
              TranslatedText(
                dispenserReport.assetId.toString(),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TranslatedText("Quantity Selected",
                  style: Theme.of(context).textTheme.titleMedium),
              TranslatedText(
                "${dispenserReport.quantitySelected.toString()} L",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TranslatedText("Quantity Dispensed",
                  style: Theme.of(context).textTheme.titleMedium),
              TranslatedText(
                "${dispenserReport.quantityDispensed.toString()} L",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
        ],
      ),
    );
  }
}
