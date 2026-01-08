import 'package:flutter/material.dart';
import 'package:project3/resources/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../account/account.dart';
import '../cart/my_cart.dart';
import '../home/Homepage.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int currentIndex = 0;
  List<Widget> pages=[
    HomePage(),
    Cart(),
    Account(),


  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xff001F3F),
      bottomNavigationBar: Container(
        decoration:  BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: Color(0xff001F3F),
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          currentIndex: currentIndex,
          selectedItemColor:  Colors.white,
          unselectedItemColor:  Colors.grey,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          items: [
            BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppImage.home,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 0 ? Colors.white : Colors.grey,
                    BlendMode.srcIn,
                  ),
                ),
                label: "Home"
            ),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppImage.cart,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 1 ?Colors.white : Colors.grey,
                    BlendMode.srcIn,
                  ),
                ),
              label: "Cart"

            ),
            BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppImage.account,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 2 ?Colors.white : Colors.grey,
                    BlendMode.srcIn,
                  ),
                ),
              label: "Account"

            ),

          ],
        ),
      ),
      body:pages[currentIndex],
    );
  }
}
