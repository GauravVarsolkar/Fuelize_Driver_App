import 'package:atd/utils/utils_export.dart';
import 'package:atd/utils/widgets/custom_dashboard_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../i18n/translated_widgets.dart';
import '../providers/routines_provider.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final routineProvider = Provider.of<RoutinesProvider>(context);
    return Card(
      color: white300,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Center(
              child: TranslatedText(
                "Dashboard",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomDashboardCard(
                    title: "Quantity\nAvailable",
                    content: routineProvider.dashBoard?.availableQuantity.toString()??"0",
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: CustomDashboardCard(
                    title: "Delivered\nQuantity",
                    content: routineProvider.dashBoard?.deliveredQuantity.toString()??'0',
                  ),
                ),
                const SizedBox(width: 8),
                // routineProvider.planDetails != null
                //     ?
                Expanded(
                        child: CustomDashboardCard(
                          title: "Duration",
                          content: routineProvider.dashBoard?.reportTime.toString()??"0",
                          // content:
                          //     '${DateTime.now().difference(routineProvider.dashBoard!.reportTime).inMinutes.toString()} ',
                        ),
                      )
                //     :
                // const Expanded(
                //         child: CustomDashboardCard(
                //           title: "Duration",
                //           content: '0 mins',
                //         ),
                //       ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: CustomDashboardCard(
                    title: "Orders\nDelivered",
                    content: routineProvider.dashBoard?.orderDelivered.toString()??"0",
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: CustomDashboardCard(
                    title: "Orders\nPending",
                    content: routineProvider.dashBoard?.orderPending.toString()??"0",
                  ),
                ),
                const SizedBox(width: 8),
                 Expanded(
                  child: CustomDashboardCard(
                    title: "Distance Travelled",
                    content: routineProvider.dashBoard?.distanceTravelled??"0",
                  ),
                ),
              ],
            ),
            /* const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                  color: red500, borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.only(top: 5, bottom: 5),
              child: const Center(
                  child: Text(
                'Running late by 25 mins',
                style: TextStyle(color: Colors.white),
              )),
            ), */
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
