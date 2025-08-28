import 'package:digipin_app/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../content/terms_and_conditions_content.dart';

class TermsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),
      appBar: AppBar(
        backgroundColor: Colors.blue,
          leading: InkWell(
             onTap: () {
               Get.to(SettingsScreen());
             },
              child: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white,)),
          title: Text('Terms & Conditions',style:  TextStyle(color: Colors.white),)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Text(termsAndConditionsText),
      ),
    );
  }
}
