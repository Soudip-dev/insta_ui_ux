import 'package:flutter/material.dart';

class Elebottonwgt extends StatelessWidget {
  final Color ? bgColor;
  final Color ?frgColor;
  final Color ?borderColor;
  final String  btName;
  final double ? fontSize;
  final FontWeight ? fontWeight;
  final double ? width;
  final double ? height;
  final Function()? onPressed;

  const Elebottonwgt({
     this.width,
     this.height,
     this.bgColor,
     this.frgColor,
     this.fontSize,
     this.fontWeight,
     this.borderColor,
    required this.btName,
    required this.onPressed,
    Key?key}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: borderColor,
        
      ),
      width: width,
      height: height,
      child: ElevatedButton(
                          
                          style: ElevatedButton.styleFrom(
                            backgroundColor: bgColor,
                            foregroundColor: frgColor,
                            
                          ),
                          onPressed: onPressed,
                          child: Text(btName,style: TextStyle(
                            fontSize: fontSize,
                            fontWeight:fontWeight, 
                            
                          ),),
                        ),
    );
  }
}