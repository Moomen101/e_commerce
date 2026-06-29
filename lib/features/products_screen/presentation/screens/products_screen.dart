import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/features/products_screen/presentation/manager/product_cubit.dart';
import 'package:ecommerce_app/features/products_screen/presentation/widgets/custom_product_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/base_state/base_state.dart';
import '../../../../core/config/get_it.dart';
import '../../../../core/widget/home_screen_app_bar.dart';

class ProductsScreen extends StatelessWidget {
  final String targetId;
  final bool isSubcategory;
  final bool isBrand;

  const ProductsScreen({
    super.key,
    required this.targetId,
    this.isSubcategory = false,
    this.isBrand = false,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return BlocProvider(
      create: (context) {
        var cubit = getIt<ProductCubit>();
        if (isBrand) {
          cubit.getProducts(brandId: targetId);
        } else if (isSubcategory) {
          cubit.getProducts(subcategoryId: targetId);
        } else {
          cubit.getProducts(categoryId: targetId);
        }
        return cubit;
      },
      child: Scaffold(
        appBar: const HomeScreenAppBar(
          automaticallyImplyLeading: true,
        ),
        body: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state.getProductState is LoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            var products = state.getProductState?.data ?? [];

            if (products.isEmpty) {
              return const Center(child: Text("No products found."));
            }

            return Padding(
              padding: const EdgeInsets.all(AppPadding.p16),
              child: Column(
                children: [
                  Expanded(
                      child: GridView.builder(
                        itemCount: products.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 7 / 9,
                        ),
                        itemBuilder: (context, index) {
                          var product = products[index];

                          // 🚨 Look here: No InkWell! We just pass the functions directly.
                          return CustomProductWidget(
                            image: product.imageCover,
                            title: product.title,
                            price: product.price.toDouble(),
                            rating: product.ratingsAverage.toDouble(),
                            discountPercentage: 10,
                            height: height,
                            width: width,
                            description: product.description,

                            // Handle Navigation Tap
                            onProductTap: () {
                              print("🚨 NAVIGATING TO PRODUCT DETAILS!");
                              Navigator.pushNamed(context, Routes.productDetails, arguments: product);
                            },

                            // Handle Favorite/Add Tap
                            onFavTap: () {
                              print("🚨 TAPPED FAVORITE FOR: ${product.title}");
                              context.read<ProductCubit>().addFav(product.id);
                            },
                          );
                        },
                        scrollDirection: Axis.vertical,
                      )
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}