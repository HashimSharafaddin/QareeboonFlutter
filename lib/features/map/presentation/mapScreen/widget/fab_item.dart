import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import '../../../../../config/colors.dart';
import '../../../../../core/representation/app_texts.dart';

class MyExpandableFabItem extends StatelessWidget {

  String? title;
  Icon icon;
  VoidCallback onClick;

  MyExpandableFabItem({super.key,
    required this.title,
    required this.icon,
    required this.onClick});

  @override
  Widget build(BuildContext context) {

    return
  Column(
    children: [
      FloatingActionButton.small(
        heroTag: 'btnOpenOption$title',
        // shape: const CircleBorder(side: BorderSide(color: Colors.black,width: 0.5)),
        elevation: 5,
        backgroundColor: colorPrimaryDark,
        foregroundColor: Colors.black,
        child:  icon,
        onPressed: onClick,
      ),

      Container(
          margin: EdgeInsets.only(top: 4),
          padding: EdgeInsets.all(4),
          child: AppText(text: title, size: 12, color: Colors.black, isBold: true,))
    ],
  );

  }

}