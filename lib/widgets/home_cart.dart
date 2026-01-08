import 'package:flutter/material.dart';
class HomeCart extends StatelessWidget {
  const HomeCart({super.key,required this.title,required this.price,required this.image});
  final String title;
  final String price;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),

      ),
      child:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                image,
                fit: BoxFit.contain,
            ),
          ),
                    ),
          Text(title,style:TextStyle(
            fontSize: 16
          )),
          Text(price,style:TextStyle(
            color:Color(0xff808080)
          ))




        ],
      )


    )
      ;
  }
}
