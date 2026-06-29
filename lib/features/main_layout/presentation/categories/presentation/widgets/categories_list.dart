import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../manager/main_cubit.dart'; // Ensure this path matches your cubit imports
import 'category_item.dart';

class CategoriesList extends StatefulWidget {
  const CategoriesList({super.key});

  @override
  State<CategoriesList> createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: ColorManager.containerGray,
          border: Border(
              top: BorderSide(
                  width: AppSize.s2,
                  color: ColorManager.primary.withOpacity(0.3)),
              left: BorderSide(
                  width: AppSize.s2,
                  color: ColorManager.primary.withOpacity(0.3)),
              bottom: BorderSide(
                  width: AppSize.s2,
                  color: ColorManager.primary.withOpacity(0.3))),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppSize.s12),
            bottomLeft: Radius.circular(AppSize.s12),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppSize.s12),
            bottomLeft: Radius.circular(AppSize.s12),
          ),
          child: BlocBuilder<MainCubit, MainState>(
            builder: (context, state) {
              final categories = state.getCategoryState?.data ?? [];

              // Read the global index from your Cubit
              int globalIndex = context.read<MainCubit>().selectedCategoryIndex;

              return ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return CategoryItem(
                    index,
                    category.name ?? '',
                    globalIndex == index,
                        (clickedIndex) {
                          String categoryId = category.id ?? '';
                          context.read<MainCubit>().changeCategory(clickedIndex, categoryId);
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}