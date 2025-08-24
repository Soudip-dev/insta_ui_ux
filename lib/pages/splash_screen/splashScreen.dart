
import 'package:flutter/material.dart';
import 'package:instagram_ui_ux/pages/login_page/loginPages.dart';
import 'package:instagram_ui_ux/utils/appColors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),(){
     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPages(),)   );
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color:AppColors.whiteBgColor,
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image.asset("assets/logo/round-instagram-logo.png",height: 80,width: 80,),
            CircleAvatar(radius: 35,backgroundImage: AssetImage("assets/logo/round-instagram-logo.png"),
            backgroundColor: AppColors.whiteBgColor,),
            
          ],
        ),
      ),
    );
  }
}