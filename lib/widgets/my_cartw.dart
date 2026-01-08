import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'counter.dart';
class CartWidget extends StatelessWidget {
  const CartWidget({super.key,required this.image,required this.title,required this.size,required this.price});
  final String image;
  final String title;
  final String size;
  final String price;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      margin: EdgeInsets.symmetric( vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xffE6E6E6)),
      ),
      child: Row(
        children: [
          Image.asset(image, width: 65, height: 70, fit: BoxFit.contain),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,style: TextStyle(fontWeight: FontWeight.w600),),
                Text("Size $size",style: TextStyle(color: Color(0xff808080)),),
                SizedBox(height: 10,),
                Text(price,style: TextStyle(fontWeight: FontWeight.w600,fontSize: 22),),



              ]
            ,


            ),
          ),
          SizedBox(width: 20,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
             SvgPicture.asset("assets/icons/deletei.svg",color:Colors.red),
              SizedBox(height: 30),
               CartCounter(),
            ],
          ),
        ],
      ),



    );
  }
}
