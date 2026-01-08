import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:project3/core/network/dio_helper.dart';
import 'package:project3/core/network/end_points.dart';
import 'package:project3/model/product_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  Future<void> getProducts({String? categoryName}) async {
    emit(HomeLoading());
    try{
      String endPoint = AppEndPoints.product;
      if (categoryName != null && categoryName.toLowerCase() != "all") {
        endPoint = "${AppEndPoints.product}/category/$categoryName";
      }
      Response response = await DioHelper.getRequest(endPoint: endPoint);
      final products = response.data as List;
      final productList = products.map((e) => ProductModel.fromJson(e)).toList();
      emit(HomeSuccess(products: productList));

    }on DioException catch(e){
      emit(HomeFailure(msg: e.toString()));
    }catch(e){
      emit(HomeFailure(msg: e.toString()));
    }
  }
}
