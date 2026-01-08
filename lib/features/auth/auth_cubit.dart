import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/network/dio_helper.dart';
import '../../core/network/end_points.dart';
import '../../model/user_model.dart';
import '../../resources/cache_helper.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  TextEditingController userNameControl=TextEditingController();
  TextEditingController emailControl=TextEditingController();
  TextEditingController passwordControl=TextEditingController();
  Future <void>login()async{
    try {
      emit(LoginLoading());
      final Response  response= await DioHelper.postRequest(
          endPoint: AppEndPoints.login,
          data: {
            "username": userNameControl.text,
            "password": passwordControl.text
          }
      );
      if(response.statusCode==200||response.statusCode==201){
        UserModel model= UserModel.fromJson(response.data);
        if(model.token!=null) {
          await CacheHelper.saveToken(model.token!);
        }
        else{
          emit(LoginFailure('No token found'));
        }
        emit(LoginSuccess());
      }
      else{
        emit(LoginFailure(response.data.toString()));
      }

    }
    on DioException catch(e){
      emit(LoginFailure(e.message??''));

    }

    catch(e) {
      emit(LoginFailure(e.toString()));
    }
    }
  Future <void>signup()async{
    try {
      emit(RegisterLoading());
      final Response  response= await DioHelper.postRequest(
          endPoint: AppEndPoints.signup,
          data :{
            "id": 0,
            "username":userNameControl.text ,
            "email": emailControl.text,
            "password": passwordControl.text
          }
      );
      if(response.statusCode==200||response.statusCode==201){
        UserModel model= UserModel.fromJson(response.data);
        if(model.token!=null) {
          await CacheHelper.saveToken(model.token!);
        }

        emit(RegisterSuccess());
      }
      else{
        emit(RegisterFailure(response.data.toString()));
      }

    }
    on DioException catch(e){
      emit(RegisterFailure(e.message??''));

    }

    catch(e) {
      emit(RegisterFailure(e.toString()));
    }
  }











}
