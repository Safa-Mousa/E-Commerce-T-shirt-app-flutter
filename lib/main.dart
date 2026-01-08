import 'package:flutter/material.dart';
import 'package:project3/features/home/Homepage.dart';
import 'package:project3/features/auth/signup/signup.dart';
import 'package:project3/features/auth/login/login.dart';
import 'package:project3/features/nav_home/view.dart';

import 'core/network/dio_helper.dart';
import 'features/account/account.dart';
import 'features/auth/login/login.dart';
import 'features/cart/my_cart.dart';
import 'features/product/product_details.dart';
import 'features/splash/view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initDio();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Splash(),

    );
  }
}
