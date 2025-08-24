

import 'package:flutter/material.dart';
import 'package:instagram_ui_ux/commonWidget/borderBottonWgt/borderBottonWgt.dart';
import 'package:instagram_ui_ux/commonWidget/elebottonWgt/elebottonWgt.dart';
import 'package:instagram_ui_ux/commonWidget/textFromFildWgt/textFormFildWidget.dart';
import 'package:instagram_ui_ux/commonWidget/textbottonWgt/textbottonWgt.dart';
import 'package:instagram_ui_ux/utils/appColors.dart';

class LoginPages extends StatelessWidget {
   LoginPages({super.key});
 final passController = TextEditingController();
  final emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteBgColor,
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                      _spacer(80),
                     _comp1(),
                     _spacer(55),
                     _logo(),
                     _spacer(95),
                     _dataIO(),
                     _spacer(0),
                     _bottomSec()
                    
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bottomSec() {
    return Column(children: [
                 Textbottonwgt(
                  onPressed: () {
                    
                  },
                  btName: "Forgor Password?",
                 ),
                 _spacer(70),
                 _spacer(70),
                 _spacer(70),
                Borderbottonwgt(
                  bttonName: "Create New Account",
                  onTap: () {
                    
                  },
    
                  ),
                   _spacer(4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  
                 Image.asset("assets/logo/meta_logo.png",width: 30,height: 30,),
                 Text("Meta",style: TextStyle(fontWeight: FontWeight.bold,color: AppColors.primaryColor,),)
                ],)
                 ],);
  }

  Column _dataIO() {
    return Column(
                  children: [
                    TextFormFildWidget(
                      controller: emailController,
        
                      hintText: "Mobile number or Email",
                      validator: (value){
        
                      } ,
                      onChanged: (value) {
                        
                      },
                    ),
                    _spacer(),
                    TextFormFildWidget(
                      controller: emailController,
                      
                      hintText: "Password",
                      validator: (value){
        
                      } ,
                      onChanged: (value) {
                        
                      },
                    ),
                    _spacer(),
                    Elebottonwgt(

                      onPressed: () {
                        
                      },
                      btName: "Log In",
                      bgColor: AppColors.primaryColor,
                      frgColor: AppColors.whiteFont,
                      width: double.infinity,
                      height: 40,
                    )
                  ],
                 );
  }

  CircleAvatar _logo() => CircleAvatar(radius: 35,backgroundImage: AssetImage("assets/logo/round-instagram-logo.png"),);

  SizedBox _spacer([double height = 20]) => SizedBox(height: height,);

  Row _comp1() {
    return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Text("English",
              style: TextStyle(
                // fontSize: 18, 
                fontWeight: FontWeight.w400,
                color: AppColors.greyFont,
                ),),
              Icon(Icons.keyboard_arrow_down,color: AppColors.greyFont,)
            ],);
  }
}