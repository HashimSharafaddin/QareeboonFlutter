import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hajj_tracking_app/config/strings.dart';

import 'app_texts.dart';

class ProgressDialog extends StatelessWidget {
  final String title;

   ProgressDialog({super.key, required this.title});


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return WillPopScope(
      onWillPop: () {
        return Future.value(false);
      },
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
        alignment: AlignmentDirectional.center,
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                  width: double.infinity,
                  // alignment: AlignmentDirectional.center,
                  margin: EdgeInsets.all(5),
                  padding: EdgeInsets.all(8),
                  child: AppText(
                    size: 20,
                    text: title,
                    color: Colors.black87,
                    isBold: true,
                  )),


              Row(

                children: [


                  Container(
                      alignment: AlignmentDirectional.center,
                      padding: EdgeInsets.all(8),
                      child: AppText(
                          size: 16,
                          text: Strings.please_wait,
                          color: Colors.black)),

                  Spacer(),




                  Container(
                      margin: EdgeInsets.all(5),
                      padding: EdgeInsets.all(8),
                      child: const CircularProgressIndicator()),

                ],

              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> _onWillPop() {
    return Future.value(false);
  }
}
