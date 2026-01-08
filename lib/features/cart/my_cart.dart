import 'package:flutter/material.dart';
import '../../widgets/counter.dart';
import '../../widgets/my_cartw.dart';
class Cart extends StatelessWidget {
   Cart({super.key});
  List<String> title=["Tshirt","Fit polo"];
  List<String> price=[r"$100",r"$100"];
  List<String> size=["L","M"];
  List<String> image=["assets/images/tshirt.png","assets/images/shoes.png"];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: BackButton(),
        title: Text("My Cart",style:TextStyle(fontWeight: FontWeight.w600,fontSize: 24)),
        centerTitle: true,

      ),
      body:Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 9),

        child: Column(
          children: [
            Expanded(child: ListView.builder(
              itemCount: title.length,
              itemBuilder: (context,index){
                return CartWidget(
                  image:image[index],
                  title: title[index],
                  size:size[index],
                  price:price[index],

                );
              },


        )),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                Text("Sub Total"),
                Text(r"$ 5.876")

              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("VAT (%)"),
                Text(r"$ 0.00")

              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Shipping fee"),
                Text(r"$ 80")

              ],
            ),
            Divider(),
            Directionality(
              textDirection: TextDirection.rtl,
              child: ElevatedButton.icon(onPressed: (){},

                  style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff3669C9),
                  shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  ),
                    fixedSize: Size(400,55),

                  ),
                  label: Text("Go To Checkout",style:TextStyle(color:Colors.white)),
                  icon: Icon(Icons.arrow_back,color: Colors.white,),),
            )




          ],

        ),
      )


    );
  }
}
