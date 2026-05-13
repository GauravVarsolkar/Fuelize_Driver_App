import 'package:flutter/material.dart';
import '../../../../utils/palette.dart';
import '../../../../utils/widgets/custom_button.dart';
import '../../data/models/routine.dart';
import '../../../../i18n/translated_widgets.dart';

enum RoutineType { order, refuel, endTrip }

class RoutineCard extends StatelessWidget {
  final Routine routine;
  final VoidCallback onTapArrived;
  final VoidCallback onTapCancel;
  final VoidCallback onTapNavigate;

  const RoutineCard(
      {Key? key,
      required this.routine,
      required this.onTapArrived,
      required this.onTapCancel,
      required this.onTapNavigate})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (routine.type) {
      case 'delivery':
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: routine.statusCode == 1
                ? Colors.white
                : routine.statusCode == 2
                    ? primary500
                    : const Color(0xff7ACC95),
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TranslatedText("Order"),
                      TranslatedText(
                        "${routine.quantity} ",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8, right: 8, top: 5, bottom: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TranslatedText(
                          routine.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        TranslatedText(
                          routine.address,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Visibility(
                          visible: routine.statusCode == 2,
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomButton(
                                  title: "Get Started",
                                  onTap: () => onTapArrived(),
                                  isSmall: true,
                                  textColor: Colors.white,
                                  backgroundColor: Colors.red,
                                  splashColor: primary500,
                                ),
                              ),
                              // const SizedBox(width: 5),
                              // Expanded(
                              //   child: CustomButton(
                              //     title: "Cancel",
                              //     onTap: () => onTapCancel(),
                              //     isSmall: true,
                              //     textColor: Colors.white,
                              //     backgroundColor: red500,
                              //   ),
                              // ),
                              const SizedBox(width: 5),
                              ClipOval(
                                child: Material(
                                  color: primary500,
                                  child: InkWell(
                                    onTap: () => onTapNavigate(),
                                    splashColor: secondary500,
                                    child: Ink(
                                      height: 50,
                                      width: 50,
                                      child: const Icon(
                                        Icons.directions,
                                        color: secondary500,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      case 'refill':
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: routine.statusCode == 1
                ? Colors.white
                : routine.statusCode == 2
                    ? primary500
                    : const Color(0xff7ACC95),
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TranslatedText("Refuel"),
                      TranslatedText(
                        "${routine.quantity} ",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8, right: 8, top: 5, bottom: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TranslatedText(
                          routine.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        TranslatedText(
                          routine.address,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Visibility(
                          visible: routine.statusCode == 2,
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomButton(
                                  title: "Arrived",
                                  onTap: () => onTapArrived(),
                                  isSmall: true,
                                  textColor: Colors.white,
                                  backgroundColor: secondary500,
                                  splashColor: primary500,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: CustomButton(
                                  title: "Cancel",
                                  onTap: () => onTapCancel(),
                                  isSmall: true,
                                  textColor: Colors.white,
                                  backgroundColor: red500,
                                ),
                              ),
                              const SizedBox(width: 5),
                              ClipOval(
                                child: Material(
                                  color: primary500,
                                  child: InkWell(
                                    onTap: () => onTapNavigate(),
                                    splashColor: secondary500,
                                    child: Ink(
                                      height: 50,
                                      width: 50,
                                      child: const Icon(
                                        Icons.directions,
                                        color: secondary500,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      case 'end':
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: routine.statusCode == 1
                ? Colors.white
                : routine.statusCode == 2
                    ? primary500
                    : const Color(0xff7ACC95),
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 8, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TranslatedText("End Trip"),
                      TranslatedText(
                        "Great Work !",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8, right: 8, top: 5, bottom: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TranslatedText(
                          "Return to parking",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        TranslatedText(
                          routine.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        TranslatedText(
                          routine.address,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Visibility(
                          visible: routine.statusCode == 2,
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomButton(
                                  // title: "Arrived",
                                  title: "Close trip",
                                  onTap: () => onTapArrived(),
                                  isSmall: true,
                                  textColor: Colors.white,
                                  backgroundColor: Colors.red,
                                  splashColor: primary500,
                                ),
                              ),
                              // const SizedBox(width: 5),
                              // Expanded(
                              //   child: CustomButton(
                              //     title: "Cancel",
                              //     onTap: () => onTapCancel(),
                              //     isSmall: true,
                              //     textColor: Colors.white,
                              //     backgroundColor: red500,
                              //   ),
                              // ),
                              const SizedBox(width: 5),
                              ClipOval(
                                child: Material(
                                  color: primary500,
                                  child: InkWell(
                                    onTap: () => onTapNavigate(),
                                    splashColor: secondary500,
                                    child: Ink(
                                      height: 50,
                                      width: 50,
                                      child: const Icon(
                                        Icons.directions,
                                        color: secondary500,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      case 'start':
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: routine.statusCode == 1
                ? Colors.white
                : routine.statusCode == 2
                    ? primary500
                    : const Color(0xff7ACC95),
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 8, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TranslatedText("Start Trip"),
                      TranslatedText(
                        "Drive Safe",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8, right: 8, top: 5, bottom: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TranslatedText(
                          routine.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        TranslatedText(
                          routine.address,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Visibility(
                          visible: routine.statusCode == 2,
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomButton(
                                  title: "Arrived",
                                  onTap: () => onTapArrived(),
                                  isSmall: true,
                                  textColor: Colors.white,
                                  backgroundColor: secondary500,
                                  splashColor: primary500,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: CustomButton(
                                  title: "Cancel",
                                  onTap: () => onTapCancel(),
                                  isSmall: true,
                                  textColor: Colors.white,
                                  backgroundColor: red500,
                                ),
                              ),
                              const SizedBox(width: 5),
                              ClipOval(
                                child: Material(
                                  color: primary500,
                                  child: InkWell(
                                    onTap: () => onTapNavigate(),
                                    splashColor: secondary500,
                                    child: Ink(
                                      height: 50,
                                      width: 50,
                                      child: const Icon(
                                        Icons.directions,
                                        color: secondary500,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      default:
        return const TranslatedText('routine type error');
    }
  }
}
