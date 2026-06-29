import 'package:ecommerce_app/core/base_state/base_state.dart'; // 👉 Added this to recognize LoadingState
import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/font_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../manager/main_cubit.dart';
import 'category_card_item.dart';
import 'sub_category_item.dart';

class SubCategoriesList extends StatelessWidget {
  const SubCategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: BlocBuilder<MainCubit, MainState>(
          builder: (context, state) {
            final categories = state.getCategoryState?.data ?? [];

            int activeIndex = context.read<MainCubit>().selectedCategoryIndex;

            final currentCategory = categories.isNotEmpty && activeIndex < categories.length
                ? categories[activeIndex]
                : null;

            return CustomScrollView(
              slivers: <Widget>[
                SliverToBoxAdapter(
                  child: Text(
                    currentCategory?.name ?? 'Category',
                    style: getBoldStyle(
                        color: ColorManager.primary, fontSize: FontSize.s14),
                  ),
                ),

                SliverToBoxAdapter(
                  child: CategoryCardItem(
                    currentCategory?.name ?? 'Category',
                    currentCategory?.image ?? ImageAssets.categoryCardImage,
                        () {
                      if (currentCategory != null) {
                        Navigator.pushNamed(context, Routes.productsScreenRoute, arguments: {
                          'id': currentCategory.id,
                          'isSubcategory': false,
                        });
                      }
                    },
                  ),
                ),

                Builder(
                  builder: (context) {
                    if (state.getSubCategoryState == null || state.getSubCategoryState is LoadingState) {
                      return const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.all(AppPadding.p28),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      );
                    }

                    final subCategories = state.getSubCategoryState?.data ?? [];

                    if (subCategories.isEmpty) {
                      return SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(AppPadding.p28),
                          child: Center(
                            child: Text(
                              "No subcategories found.",
                              style: getMediumStyle(color: ColorManager.primary),
                            ),
                          ),
                        ),
                      );
                    }

                    return SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        childCount: subCategories.length,
                            (context, index) {
                          var item = subCategories[index];
                          return SubCategoryItem(
                            item.name ?? '',
                            ImageAssets.categoryCardImage,
                                () {
                                  Navigator.pushNamed(context, Routes.productsScreenRoute, arguments: {
                                    'id': item.id,
                                    'isSubcategory': true,
                                  });
                            },
                          );
                        },
                      ),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.75,
                        mainAxisSpacing: AppSize.s4,
                        crossAxisSpacing: AppSize.s12,
                      ),
                    );
                  },
                )
              ],
            );
          }
      ),
    );
  }
}