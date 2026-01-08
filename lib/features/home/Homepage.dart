import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project3/widgets/category_item.dart';
import 'package:project3/widgets/home_cart.dart';
import '../category_bar/category_cubit.dart';
import '../category_bar/view.dart';
import '../product/product_details.dart';
import 'home_cubit.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => HomeCubit()..getProducts()),
        BlocProvider(create: (context) => CategoryCubit()..getCategories()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.only(top: 60, right: 20, left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Discover", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xff808080)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xff808080)),
                        ),
                        filled: true,
                        hintText: "Search for clothes...",
                        hintStyle: const TextStyle(color: Color(0xff808080)),
                        prefixIcon: const Icon(Icons.search, color: Color(0xff808080)),
                        fillColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 60, height: 60,
                    decoration: BoxDecoration(color: const Color(0xff3669C9), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.tune, color: Colors.white, size: 30),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const CategoryBar(),

              const SizedBox(height: 20),


              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is HomeFailure) {
                      return Center(child: Text(state.msg));
                    }
                    if (state is HomeSuccess) {
                      return GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.4,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                        itemCount: state.products.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Product(product: state.products[index])));
                            },
                            child: HomeCart(
                              title: state.products[index].title ?? "Item",
                              price: "\$ ${state.products[index].price}",
                              image: state.products[index].image ?? "",
                            ),
                          );
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}