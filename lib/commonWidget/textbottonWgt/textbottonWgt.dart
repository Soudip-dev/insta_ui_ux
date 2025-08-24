import 'package:flutter/material.dart';

class Textbottonwgt extends StatelessWidget {
    final VoidCallback onPressed;
    final String btName;
    final Color ? color;
  const Textbottonwgt({
    required this.onPressed,
    required this.btName,
     this.color,
    Key?key}):super( key: key);

  @override
  Widget build(BuildContext context) {
    return  TextButton(
                    onPressed: onPressed, 
                    child: Text(btName,style: TextStyle(color: color),
                    ),);
  }
}