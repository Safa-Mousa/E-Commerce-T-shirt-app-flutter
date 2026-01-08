import 'package:flutter/material.dart';
import 'package:project3/resources/app_field.dart';

import '../resources/app_field.dart';
class CustomPassswordField extends StatefulWidget {
  const CustomPassswordField({super.key,
    required this.hint,this.controller});
  final String hint;
  final TextEditingController? controller;

  @override
  State<CustomPassswordField> createState() => _CustomPassswordFieldState();
}

class _CustomPassswordFieldState extends State<CustomPassswordField> {
  bool isHidden=true;
  @override
  Widget build(BuildContext context) {
    return AppField(
      controller: widget.controller,
        hintText:widget.hint,
        obscureText: isHidden,
        endIcon:GestureDetector(
          onTap: (){
            setState(() {
              isHidden=!isHidden;
            });
          },
          child:isHidden?
          Icon(Icons.visibility_off_rounded,color:Color(0xff808080),)
              :Icon(Icons.visibility,color: Color(0xff3669C9),),




        ));
  }
}
