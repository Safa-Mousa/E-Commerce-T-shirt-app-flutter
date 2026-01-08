import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../resources/cache_helper.dart';
import '../auth/login/login.dart';
import '../home/Homepage.dart';
import '../nav_home/view.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    Future.delayed(
        Duration(seconds: 6),()async{
      CacheHelper.getToken().then((value) {
        if (!mounted) return;
        if(value.isNotEmpty){
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder:
              (context) => HomeNav()));
        }
        else{
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder:
              (context) => Login()));

        }
      },);
    }

    );


    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Lottie.asset("assets/json/sp.json"),
      ),
    );
  }
}
