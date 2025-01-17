import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hajj_tracking_app/features/map/presentation/gatheringPoints/viewController/gather_point_controller.dart';
import 'package:intl/intl.dart';
import '../../../../../config/app_dimensions.dart';
import '../../../../../config/colors.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/custom_input_widget.dart';
import '../../../../../core/representation/main_button.dart';


class SaveGatherPointDialog extends StatefulWidget {


  final LatLng latLng;

  const SaveGatherPointDialog({required this.latLng, super.key});

  @override
  SaveGatherPointDialogState createState() => SaveGatherPointDialogState();
}

class SaveGatherPointDialogState extends State<SaveGatherPointDialog> {
  final GatheringPointsController ctrl = Get.find();

   final _formKey = GlobalKey<FormState>();


   final nameTextCtrl = TextEditingController();
   final descTextCtrl = TextEditingController();
   final timeTextCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return
      Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
        child:
        Padding(padding: const EdgeInsets.all(15),
          child:
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.save, size: 25, color: colorPrimary,),
                  const SizedBox(width: 5,),
                  Text(Strings.gatheringPoint, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),), // Localized title
                  Spacer(),
                  InkWell(
                    child: const Icon(Icons.close, size: 25, color: Colors.black,),
                    onTap: () { Navigator.pop(context); },
                  )
                ]
            ),


              SizedBox(height: AppDimensions.getHeight(context, 2),),



              Form(
              key: _formKey,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [


                    CustomInputWidget(
                        keyboardType: TextInputType.text,
                        kController: nameTextCtrl,
                        action: TextInputAction.next,
                        hintText: 'إسم النقطة',
                        validator: (value) {
                          if(value==null || value.isEmpty) {return Strings.enterValue;}
                          return null;
                        },
                        onSaved: (newValue) {}),

                    SizedBox(height: AppDimensions.getHeight(context, 1),),



                    CustomInputWidget(
                        kController: descTextCtrl,
                        keyboardType: TextInputType.text,
                        action: TextInputAction.next,
                        hintText: 'الوصف',
                        validator: (value) {
                          if(value==null || value.isEmpty) {return Strings.enterValue;}
                          return null;
                        },
                        onSaved: (newValue) {}),


                    SizedBox(height: AppDimensions.getHeight(context, 1),),


                    Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            child:
                            CustomInputWidget(
                                kController: timeTextCtrl,
                                keyboardType: TextInputType.text,
                                action: TextInputAction.next,
                                hintText: 'الوقت',
                                validator: (value) {
                                  if(value==null || value.isEmpty) {return Strings.enterValue;}
                                  return null;
                                },
                                onSaved: (newValue) {}),
                          ),

                          IconButton(
                              icon: Icon(Icons.watch_later_outlined, color: colorSelectedLight, size: 30,),
                              padding: EdgeInsets.all(5),
                              onPressed: () {
                                _pickTime(context, timeTextCtrl);
                              },
                          )

                        ]
                    ),

                    SizedBox(height: AppDimensions.getHeight(context, 2),),



                    Obx(() =>
                    ctrl.isLoading.value? const CircularProgressIndicator():

                    MainButton(
                        text: 'حفظ',
                        onTap: () {
                          if(_formKey.currentState!.validate()){
                            ctrl.startAddNewPoint(nameTextCtrl.text, descTextCtrl.text,  timeTextCtrl.text, widget.latLng);
                          }
                        }
                        ),
                    )

                  ]
              )
              ),

              const SizedBox(height: 30,),

            ],
          ),

        )
    );
  }


   late DateTime selectedDateTime =DateTime.now().add(const Duration(minutes: 1));
   Future<void> _pickTime(BuildContext context, TextEditingController textEditingController) async {
     final res = await showTimePicker(
       initialTime: TimeOfDay.fromDateTime(selectedDateTime),
       context: context,
       initialEntryMode: TimePickerEntryMode.dialOnly,
       builder: _hourFormatBuilder,
     );

     if (res != null) {
       final DateTime now = DateTime.now();
       selectedDateTime = now.copyWith(
         hour: res.hour,
         minute: res.minute,
         second: 0,
         millisecond: 0,
         microsecond: 0,
       );
       textEditingController.text = DateFormat("yyyy-MM-dd HH:mm:ss").format(selectedDateTime) ;
       setState(() {});
     }
   }


   Widget _hourFormatBuilder(BuildContext context, Widget? child) {
     final mediaQueryData = MediaQuery.of(context);

     return MediaQuery(
       data: mediaQueryData.alwaysUse24HourFormat ? mediaQueryData : mediaQueryData.copyWith(alwaysUse24HourFormat: true),
       child: child!,
     );
   }

}

