import 'package:flutter/material.dart';
import 'package:atd/i18n/translated_widgets.dart';
import '../../../../../../utils/utils_export.dart';

class StockInPage extends StatelessWidget {
  const StockInPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TranslatedText(
            "Products",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          ListTile(
            onTap: (){},
            style: ListTileStyle.list,
            horizontalTitleGap: 10,
            contentPadding:
            const EdgeInsets.only(left: 10, right: 10),
            title: const TranslatedText("Lubricant"),
            subtitle: const TranslatedText("Vashi Retail Outlet"),
            trailing: const TranslatedText("4"),
            leading: const ImageIcon(AssetImage("$imagesPath/icons/lubricant.png")),
          ),
          ListTile(
            onTap: (){},
            style: ListTileStyle.list,
            horizontalTitleGap: 10,
            contentPadding:
            const EdgeInsets.only(left: 10, right: 10),
            title: const TranslatedText("Jerry Can"),
            subtitle: const TranslatedText("Nerul Retail Outlet"),
            trailing: const TranslatedText("7"),
            leading: const ImageIcon(AssetImage("$imagesPath/icons/jerry_can.png")),
          ),
          ListTile(
            onTap: (){},
            style: ListTileStyle.list,
            horizontalTitleGap: 10,
            contentPadding:
            const EdgeInsets.only(left: 10, right: 10),
            title: const TranslatedText("Lubricant"),
            subtitle: const TranslatedText("Nerul Retail Outlet"),
            trailing: const TranslatedText("2"),
            leading: const ImageIcon(AssetImage("$imagesPath/icons/lubricant.png")),
          ),
        ],
      ),
    );
  }
}
