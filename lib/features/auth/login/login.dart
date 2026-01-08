import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:project3/resources/app_field.dart';
import 'package:project3/features/auth/signup/signup.dart';
import 'package:project3/widgets/custom_password_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../resources/snack_bar.dart';
import '../../home/Homepage.dart';
import '../../nav_home/view.dart';
import '../auth_cubit.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: Scaffold(
          backgroundColor: Colors.white,
          body: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {

                if(state is LoginFailure){
                  showMySnackBar(
                    msg:state.errMsg,
                    type:AnimatedSnackBarType.error,
                    context:context
                  );
                }
                if(state is LoginSuccess){
                  showMySnackBar(
                    msg:"Login is success",
                    type:AnimatedSnackBarType.success,
                    context:context
                  );
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) {
                      return HomeNav();
                    })

                  );
                }
              },

            builder: (context, state) {
              final cubit =context.read<AuthCubit>();
              if(state is LoginLoading){
                return Center(child: CircularProgressIndicator());

              }
              return Padding(
                padding: const EdgeInsets.only(top: 60, right: 20, left: 20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text("Login to your account", style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      )),
                      Text("It’s great to see you again.", style: TextStyle(
                        color: Color(0xff808080),
                        fontSize: 16,
                      )),
                      SizedBox(height: 30,),
                      Text("User Name", style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      )
                      ),
                      AppField(hintText: "Enter your email address",
                        endIcon: SizedBox(),
                        controller: cubit.userNameControl,

                      ),
                      SizedBox(height: 15,),
                      Text("Password", style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,)),
                      CustomPassswordField(hint: " Enter your password",controller: cubit.passwordControl,),
                      SizedBox(height: 60,),
                      ElevatedButton(onPressed: () {
                        cubit.login();

                      },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff3669C9),
                              fixedSize: Size(400, 55),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              )

                          ),
                          child: Text("Sign In", style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),)

                      ),
                      SizedBox(height: 230,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account?", style: TextStyle(
                            color: Color(0xff808080),

                          )),
                          SizedBox(width: 5,),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                  MaterialPageRoute(builder: (context) {
                                    return Signup();
                                  })
                              );
                            },
                            child: Text("Join", style: TextStyle(
                              fontWeight: FontWeight.w500,
                            ),),
                          ),
                        ],
                      )
                      ,


                    ],
                  ),
                ),
              );
            },
          )


      ),
    );
  }
}
//if(state is LoginFailure){
// showMySnackBar(msg: state.errMsg, type: AnimatedSnackBarType.error, context: context);
//}
//
