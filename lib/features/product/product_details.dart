import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:project3/model/product_model.dart';

import '../cart/my_cart.dart';
class Product extends StatefulWidget {
  const Product({super.key,required this.product});
  final ProductModel product;

  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title:Text("Details",style:TextStyle(fontWeight: FontWeight.w600,fontSize: 24)),
        centerTitle: true,
        leading:BackButton(
          onPressed:() {
            Navigator.pop(context);},

        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Center(
                  child: Container(
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:  Image.network(widget.product.image??"",fit: BoxFit.contain,),
          
                  ),
                ),
          
              Text(widget.product.title??"",style: TextStyle(
                fontWeight: FontWeight.w600,fontSize: 22
              ),),
              Row(
                spacing: 5,
                children: [
                  Icon(Icons.star,color: Color(0xffFFA928),),
                  Text("4.0/5",style: TextStyle(fontWeight: FontWeight.w500),),
                  Text("(45 reviews)",style: TextStyle(
                    color: Colors.grey
                  ),),
                ],
              ),
              SizedBox(height: 13,),
          
              Text(widget.product.description??'',style:TextStyle(color:Color(0xff808080))),
              SizedBox(height: 17,),
          
              Divider(),
              SizedBox(height: 14,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
          
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Price",style: TextStyle(color: Color(0xff808080)),),
                      Text("\$ ${widget.product.price} ",style: TextStyle(fontWeight: FontWeight.w600,fontSize: 22),),
          
          
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: (){
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Cart()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff3669C9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      fixedSize: Size(200,55)),
                    label:Text("Add to cart",style: TextStyle(color: Colors.white),),
                    icon:SvgPicture.asset("assets/icons/cartd.svg",color:Colors.white),
          
                  )
                ],
              )
          
            ],
          
          ),
        ),
      ),




    );
  }
}
