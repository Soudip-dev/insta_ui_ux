

import 'package:flutter/material.dart';
import 'package:instagram_ui_ux/utils/appColors.dart';

class Borderbottonwgt extends StatelessWidget {
  final String bttonName;
  final double hight;
  final double width;
  final Color  borderColor;
  final Function() onTap;
  const Borderbottonwgt({
    required this.onTap,
    required this.bttonName,
     this.hight = 40,
     this.width = double.infinity,
     this.borderColor = AppColors.primaryColor,
    Key?key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  InkWell(
                     onTap: onTap,
                     child: Container(
                      
                      alignment: Alignment.center,
                      width: width,
                      height: hight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: borderColor)
                      ),
                      child: Text(bttonName),
                     ),
                   );
  }
}