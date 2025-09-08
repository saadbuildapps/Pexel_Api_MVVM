import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/instance_manager.dart';
import 'package:pixel_api_mvvm/MVVM/Repository/api_repo.dart';
import 'package:pixel_api_mvvm/MVVM/Screens/HomeScreen.dart';
import 'package:pixel_api_mvvm/MVVM/Services/api_services.dart';

void main() {
  Get.put<ApiServices>(ApiServices(), permanent: true);
  Get.put<ApiRepo>(ApiRepo(), permanent: true);
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}
