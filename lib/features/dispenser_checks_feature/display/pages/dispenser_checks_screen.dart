import 'package:atd/core/errors/failures.dart';
import 'package:atd/features/home_navigation_feature/display/pages/home_screen.dart';
import 'package:atd/features/login_feature/data/models/session_stage.dart';
import 'package:atd/features/login_feature/display/provider/login_provider.dart';
import 'package:atd/utils/utils_export.dart';
import 'package:atd/utils/widgets/failure_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dispenser_checks_provider.dart';
import 'create_dispenser_check_screen.dart';
import '../../../../i18n/translated_widgets.dart';

class DispenserChecksScreen extends StatelessWidget {
  const DispenserChecksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dispenserChecksProvider =
        Provider.of<DispenserChecksProvider>(context);
    final loginProvider = Provider.of<LoginProvider>(context);
    return Scaffold(
      appBar: AppBar(actions: [
        const Center(child: TranslatedText('Logout')),
        IconButton(
            onPressed: () async {
              await loginProvider
                  .changeSessionStage(sessionStage: SessionStage.logout)
                  .whenComplete(() {
                Navigator.of(context).pushNamed('/login');
              });
            },
            icon: const Icon(Icons.logout)),
        const SizedBox(width: 10),
      ]),
      body: Stack(
        children: [
          const CustomBackground(),
          SafeArea(
            child: Card(
              margin: const EdgeInsets.all(20),
              color: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 10),
                      const Center(
                        child: TranslatedText(
                          "Dispenser Checks",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Divider(),
                      ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 10),
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount:
                            dispenserChecksProvider.dispenserChecksList.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: DispenserCheckCard(
                                dispenserCheck: dispenserChecksProvider
                                    .dispenserChecksList[index]),
                          );
                        },
                      ),
                      dispenserChecksProvider.message != null
                          ? Center(
                              child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: TranslatedText(dispenserChecksProvider.message!),
                            ))
                          : const SizedBox.shrink(),
                      Row(
                        children: [
                          Expanded(
                              child: CustomButton(
                                  backgroundColor: Colors.red,
                                  textColor: Colors.white,
                                  onTap: () => saveClickEvent(loginProvider,
                                      dispenserChecksProvider, context),
                                  title: 'Save')),
                          const SizedBox(width: 10),
                          FloatingActionButton(
                            onPressed: () =>
                                navigateToCreateDispenserCheck(context),
                            child: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void navigateToCreateDispenserCheck(BuildContext context) {
    Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const CreateDispenserCheck()));
  }

  void saveClickEvent(
      LoginProvider loginProvider,
      DispenserChecksProvider dispenserChecksProvider,
      BuildContext context) async {
    await dispenserChecksProvider
        .eitherFailureOrSetDispenserChecks(
            apiToken: loginProvider.userDetails!.apiToken!)
        .then((isSuccess) {
      if (isSuccess) {
        loginProvider.changeSessionStage(sessionStage: SessionStage.dashboard);
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => const HomeScreen()));
      } else {
        showDialog(
            context: context,
            builder: (context) => FailureDialog(
                content:
                    dispenserChecksProvider.failure!.errorMessage.toString()));
      }
    });
  }
}
