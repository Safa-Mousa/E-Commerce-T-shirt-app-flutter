import 'package:flutter/material.dart';
class AppField extends StatelessWidget {
  const AppField({
    super.key,

    this.obscureText=false,
    required this.endIcon,
    required this.hintText,
    this.controller
  });


  final bool obscureText;
  final Widget endIcon;
  final String hintText;
  final TextEditingController? controller;



  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      width: double.infinity,
      height: 53,
      child: TextFormField(
        controller: controller,
          obscureText: obscureText,
          decoration:InputDecoration(
              filled:true,
              suffixIcon: endIcon,
              fillColor:Colors.white,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color:Color(0xffE6E6E6)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color:Colors.grey),
                borderRadius: BorderRadius.circular(10),

              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color:Colors.red),

              ),


              hintText: hintText,
              hintStyle:TextStyle(
                color:Color(0xff999999),
                fontSize:16,

              )


          )

      ),
    );
  }
}