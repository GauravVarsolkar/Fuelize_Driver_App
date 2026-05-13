import 'dart:io';
import 'package:atd/core/services/image_picker_service.dart';
import 'package:atd/features/image_upload_feature/display/providers/image_upload_provider.dart';
import 'package:atd/features/vehicle_readings_feature/data/models/image_details.dart';
import 'package:atd/utils/widgets/provider_export.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../utils/utils_export.dart';
import '../../../../../utils/widgets/image_full_screen_view.dart';
import '../../../../non_diseal_delivery/lpg_return_and_deliver_screen.dart';
import '../../../data/models/asset.dart';
import '../../../data/models/routine.dart';
import '../../../../../i18n/translated_widgets.dart';
class CreateAssetReportScreen extends StatefulWidget {
  final Routine routine;
  final int index;

  const CreateAssetReportScreen(
      {Key? key, required this.routine, required this.index})
      : super(key: key);

  @override
  State<CreateAssetReportScreen> createState() =>
      _CreateAssetReportScreenState();
}

class _CreateAssetReportScreenState extends State<CreateAssetReportScreen> {
  final ImagePicker picker = ImagePicker();
  final quantityController = TextEditingController();
  final assetOdometerController = TextEditingController();
  XFile? image;
  List<ImageDetails> imageList = [];
  Asset? dropDownAsset;

  @override
  void initState() {
    if (widget.routine.assetList == null || widget.routine.assetList!.isEmpty) {
      widget.routine.assetList = [
        Asset(
            id: null,
            name: 'Other Asset',
            type: 'NA',
            qrCode: 'NA',
            quantity: 0)
      ];
      dropDownAsset = widget.routine.assetList!.first;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final routineProvider = Provider.of<RoutinesProvider>(context);
    final loginProvider = Provider.of<LoginProvider>(context);
    final imageUploadProvider = Provider.of<ImageUploadProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          const CustomBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Card(
                    color: white500,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 10),
                          Center(
                            child: TranslatedText("Asset Report",
                                style: Theme.of(context).textTheme.titleMedium),
                          ),
                          const SizedBox(height: 20),
                          TranslatedText(
                            "Select Asset",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          DropdownButton<Asset>(
                            autofocus: true,
                            isExpanded: true,
                            enableFeedback: true,
                            hint: const TranslatedText("SELECT"),
                            alignment: AlignmentDirectional.centerEnd,
                            value: dropDownAsset,
                            items: widget.routine.assetList
                                ?.map<DropdownMenuItem<Asset>>((Asset value) {
                              return DropdownMenuItem<Asset>(
                                value: value,
                                child: TranslatedText(value.name),
                              );
                            }).toList(),
                            elevation: 16,
                            onChanged: (Asset? asset) {
                              debugPrint(
                                  'SELECTED ASSET : ${asset.toString()}');
                              setState(() {
                                dropDownAsset = asset;
                                if (dropDownAsset?.quantity != null) {
                                  quantityController.text =
                                      dropDownAsset!.quantity.toString();
                                }
                              });
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.all(2),
                            child: Center(
                              child: TranslatedText(
                                'OR',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                          // ListTile(
                          //   contentPadding: const EdgeInsets.all(0),
                          //   title: Text(
                          //     "Scan QR",
                          //     style: Theme.of(context).textTheme.subtitle1,
                          //   ),
                          //   trailing: IconButton(
                          //       onPressed: () {},
                          //       icon: const Icon(Icons.qr_code_2_rounded)),
                          // ),
                          // const Divider(),
                          // const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: TranslatedText(
                                  "Quantity",
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: CustomTextField(
                                  controller: quantityController,
                                  hintText: 'Enter Quantity',
                                  isNumber: true,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          dropDownAsset != null &&
                                  dropDownAsset!.type == 'vehicle'
                              ? CustomTextField(
                                  controller: assetOdometerController,
                                  hintText: 'Enter Asset Odometer',
                                  isNumber: true,
                                )
                              : const SizedBox.shrink(),
                          // const SizedBox(height: 10),
                          // ListTile(
                          //   contentPadding: const EdgeInsets.all(0),
                          //   title: Text(
                          //     "Upload image",
                          //     style: Theme.of(context).textTheme.subtitle1,
                          //   ),
                          //   subtitle: const Text(
                          //       "Kindly upload the images of DU receipt"),
                          //   trailing: IconButton(
                          //       onPressed: () async {
                          //         ImagePickerService.pickImage().then((image) {
                          //           if (image != null) {
                          //             setState(() {
                          //               imageList.add(ImageDetails(
                          //                   image: image,
                          //                   imagePath: image.path));
                          //             });
                          //           }
                          //         });
                          //       },
                          //       icon: const Icon(Icons.camera_alt)),
                          // ),
                          // const SizedBox(height: 10),
                          // SizedBox(
                          //   height: 50,
                          //   width: double.maxFinite,
                          //   child: ListView.builder(
                          //       shrinkWrap: true,
                          //       scrollDirection: Axis.horizontal,
                          //       itemCount: imageList.length,
                          //       itemBuilder: (context, index) => InkWell(
                          //             onTap: () => Navigator.of(context)
                          //                 .push(MaterialPageRoute(
                          //               builder: (context) => ImageView(
                          //                 imagePath:
                          //                     imageList[index].imagePath!,
                          //                 hero: 'asset',
                          //                 index: index,
                          //               ),
                          //             )),
                          //             child: Padding(
                          //               padding: const EdgeInsets.all(1),
                          //               child: ClipRRect(
                          //                 borderRadius:
                          //                     BorderRadius.circular(15),
                          //                 child: Hero(
                          //                   tag: 'asset$index',
                          //                   child: Image.file(
                          //                     File(imageList[index].imagePath!),
                          //                     width: 50,
                          //                     height: 50,
                          //                     fit: BoxFit.cover,
                          //                   ),
                          //                 ),
                          //               ),
                          //             ),
                          //           )),
                          // ),
                          // const SizedBox(height: 10),
                          SizedBox(height: 10,),
                          CustomButton(
                            backgroundColor: Colors.red,
                              textColor: Colors.white,
                              onTap: () {

                                saveClickEvent(
                                  context: context,
                                  asset: dropDownAsset!,
                                  image: image,
                                  quantity: double.tryParse(
                                      quantityController.text),
                                  // imageUploadProvider: imageUploadProvider,
                                  routineProvider: routineProvider,
                                  loginProvider: loginProvider,
                                  index: widget.index,
                                );
                                routineQuantity.value = double.tryParse(quantityController.text)??0.0;
                              },
                              title: "Save"),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void saveClickEvent(
      {required Asset asset,
      required double? quantity,
      required XFile? image,
      required BuildContext context,
      // required ImageUploadProvider imageUploadProvider,
      required RoutinesProvider routineProvider,
      required LoginProvider loginProvider,
      required int index}) async {
    await routineProvider
        .createAssetDelivery(
      loginProvider: loginProvider,
      asset: asset,
      // imageUploadProvider: imageUploadProvider,
      // imageList: imageList,
      index: index,
      quantity: quantity,
    )
        .then((result) {
      switch (result) {
        case Result.quantityFormat:
          showSnackBar(
              context: context, message: "Please enter right quantity format");
          break;
        case Result.quantityGreater:
          showSnackBar(
              context: context,
              message: "Quantity is greater than the order quantity");
          break;
        case Result.image:
          showSnackBar(
              context: context,
              message: "Please upload the image of the totalizer or receipt");
          break;
        case Result.imageUpload:
          showSnackBar(context: context, message: "Failed to upload image");
          break;
        case Result.success:
          showSnackBar(context: context, message: "Asset Report Added");
          Navigator.of(context).pop();
          break;
      }
    });
  }
}

class AssetImageView extends StatelessWidget {
  final String imagePath;

  const AssetImageView({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: "asset_image",
      child: Image.file(
        File(imagePath),
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
    );
  }
}
