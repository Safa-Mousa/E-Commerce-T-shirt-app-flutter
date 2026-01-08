import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:project3/resources/app_field.dart';
import 'package:project3/widgets/custom_password_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../resources/snack_bar.dart';
// import '../../home/Homepage.dart';
import '../../nav_home/view.dart';
import '../auth_cubit.dart';
import '../login/login.dart';

class Signup extends StatelessWidget {
  Signup({super.key});
TextEditingController confirmPasswordControl=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is RegisterFailure) {
              showMySnackBar(
                msg: state.errMsg,
                type: AnimatedSnackBarType.error,
                context: context,
              );
            }
            if (state is RegisterSuccess) {
              showMySnackBar(
                msg: "Register is success",
                type: AnimatedSnackBarType.success,
                context: context,
              );
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const HomeNav()),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<AuthCubit>();

            if (state is RegisterLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return Padding(
              padding: const EdgeInsets.only(top: 60, right: 20, left: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Create an account",
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
                    const Text("Let's create your account.",
                        style: TextStyle(color: Color(0xff808080), fontSize: 16)),
                    const SizedBox(height: 30),
                    const Text("Full Name",
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                    AppField(
                      hintText: "Enter your full name",
                      endIcon: const SizedBox(),
                      controller: cubit.userNameControl,
                    ),
                    const SizedBox(height: 15),
                    const Text("Enter your email address",
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                    AppField(
                      hintText: "Enter your email address",
                      endIcon: const SizedBox(),
                      controller: cubit.emailControl,
                    ),
                    const SizedBox(height: 15),
                    const Text("Password",
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                    CustomPassswordField(
                      hint: " Enter your password",
                      controller: cubit.passwordControl,
                    ),
                    const SizedBox(height: 15),
                    const Text(" Confirm Password",
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                    CustomPassswordField(
                      hint: " Enter your password",
                      controller: confirmPasswordControl,
                    ),
                    const SizedBox(height: 45),
                    ElevatedButton(
                      onPressed: () {

                        if(cubit.passwordControl.text!=confirmPasswordControl.text){
                          showMySnackBar(msg: "confirm password is not match", type: AnimatedSnackBarType.warning, context: context);
                          return;
                        }
                        cubit.signup();

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff3669C9),
                        fixedSize: const Size(400, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Create an account",
                        style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 60),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Already have an account?",
                            style: TextStyle(color: Color(0xff808080))),
                        const SizedBox(width: 4),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (context) => const Login()),
                            );
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}