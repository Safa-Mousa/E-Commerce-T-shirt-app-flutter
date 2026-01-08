import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

import '../../core/network/dio_helper.dart';
import '../../core/network/end_points.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());
  Future<void>getCategories()async{
    emit(CategoryLoading());
    try{
      final response=await DioHelper.getRequest(endPoint: AppEndPoints.categories);
      final data = response.data as List;
      emit(CategorySuccess(categories: data));

    }on DioException catch(e){
      emit(CategoryFailure(msg: e.message??''));
    }catch(e){
      emit(CategoryFailure(msg: e.toString()));
    }
  }

}
