import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../resources/cache_helper.dart';
import '../auth/login/login.dart';
class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: BackButton(),
        title: Text("Account",style:TextStyle(fontWeight: FontWeight.w600,fontSize: 24)),
        centerTitle: true,

      ),
      body: Column(

        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgPicture.asset("assets/icons/box.svg"),
                    SizedBox(width: 14,),
                    Text("My orders"),

                  ]

                ),
                Icon(Icons.arrow_forward_ios,color:Color(0xffAAAAAA),size: 22,),


              ],
            ),
          ),
          SizedBox(height: 20,),
          Divider(
            color:Color(0xffAAAAAA),
            thickness: 8,
          ),
          SizedBox(height: 16,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                    children: [
                      SvgPicture.asset("assets/icons/details.svg"),
                      SizedBox(width: 14,),
                      Text("My Details"),

                    ]

                ),
                Icon(Icons.arrow_forward_ios,color:Color(0xffAAAAAA),size: 22,),


              ],
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.only(left: 50,right: 21),
            child: Divider(),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                    children: [
                      SvgPicture.asset("assets/icons/address.svg"),
                      SizedBox(width: 14,),
                      Text("Address Book"),

                    ]

                ),
                Icon(Icons.arrow_forward_ios,color:Color(0xffAAAAAA),size: 22,),


              ],
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.only(left: 50,right: 21),
            child: Divider(),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                    children: [
                      SvgPicture.asset("assets/icons/question.svg"),
                      SizedBox(width: 14,),
                      Text("FAQS"),

                    ]

                ),
                Icon(Icons.arrow_forward_ios,color:Color(0xffAAAAAA),size: 22,),


              ],
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.only(left: 50,right: 21),
            child: Divider(),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                    children: [
                      SvgPicture.asset("assets/icons/headphones.svg"),
                      SizedBox(width: 14,),
                      Text("Help Center"),

                    ]

                ),
                Icon(Icons.arrow_forward_ios,color:Color(0xffAAAAAA),size: 22,),


              ],
            ),
          ),
          SizedBox(height: 20,),
          Divider(
            color:Color(0xffE6E6E6),
            thickness: 8,
          ),
          Spacer(),
          

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ElevatedButton.icon(onPressed: () async {

                     await CacheHelper.deleteToken();
                     if (context.mounted) {
                     Navigator.of(context).pushAndRemoveUntil(
                   MaterialPageRoute(builder: (context) => const Login()),
                    (route) => false,);}
                     },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: BorderSide.none,
                  shadowColor: Colors.transparent,


                  fixedSize: Size(160,55),

                ),
                label: Text("Logout",style:TextStyle(color:Colors.red)),
                icon: SvgPicture.asset("assets/icons/logout.svg",color: Colors.red,),)
            ],
          ),
          SizedBox(height:110),





        ],
      ),




    );
  }
}
