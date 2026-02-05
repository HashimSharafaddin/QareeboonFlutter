import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import '../../../../../config/colors.dart';
import '../../../../../core/representation/app_texts.dart';

class MyExpandableFabItem extends StatelessWidget {

  String? title;
  Widget icon;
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
         elevation: 5,
        backgroundColor: colorPrimaryDark,
        foregroundColor: Colors.black,
        onPressed: onClick,
        child:  icon,
      ),

      Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white.withOpacity(0.5)),
          padding: EdgeInsets.all(5),
          margin: const EdgeInsets.only(top: 4),
          child: AppText(text: title, size: 12, color: Colors.black, isBold: true,))
    ],
  );

  }

}