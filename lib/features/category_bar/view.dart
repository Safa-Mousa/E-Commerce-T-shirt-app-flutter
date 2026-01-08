import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project3/features/category_bar/category_cubit.dart';

import '../../widgets/category_item.dart';
import '../home/home_cubit.dart';

class CategoryBar extends StatefulWidget {
  const CategoryBar({super.key});

  @override
  State<CategoryBar> createState() => _CategoryBarState();
}

class _CategoryBarState extends State<CategoryBar> {

  dynamic selectedCategory = "all";

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        if (state is CategorySuccess) {

          final cleanCategories = state.categories.map((e) => e.toString().trim()).toList();
          final allCategories = ["all", ...cleanCategories];

          return SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: allCategories.length,
              itemBuilder: (context, index) {
                final String categoryName = allCategories[index];


                final bool isSelected = selectedCategory.toString().toLowerCase() ==
                    categoryName.toLowerCase();

                return GestureDetector(
                  onTap: () {
                    print("Selected: $categoryName");
                    setState(() {
                      selectedCategory = categoryName;
                    });
                    context.read<HomeCubit>().getProducts(categoryName: categoryName);
                  },
                  child: CategoryItem(
                    title: categoryName.toUpperCase(),
                    isSelected: isSelected,
                  ),
                );
              },
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}