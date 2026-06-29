import 'dart:async';
import 'package:ecommerce_app/core/base_state/base_state.dart';
import 'package:ecommerce_app/features/main_layout/presentation/home/presentation/widgets/custom_brand_widget.dart';
import 'package:ecommerce_app/features/main_layout/presentation/home/presentation/widgets/custom_category_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/resources/assets_manager.dart';
import '../../../../../core/routes_manager/routes.dart';
import '../../../../../core/widget/product_card.dart';
import '../../../data/models/category_response.dart';
import '../../manager/main_cubit.dart';
import 'widgets/custom_ads_widget.dart';
import 'widgets/custom_section_bar.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int _currentIndex = 0;
  late Timer _timer;

  final List<String> adsImages = [
    ImageAssets.carouselSlider1,
    ImageAssets.carouselSlider2,
    ImageAssets.carouselSlider3,
  ];

  @override
  void initState() {
    super.initState();
    _startImageSwitching();

    context.read<MainCubit>().getBrands();
  }

  void _startImageSwitching() {
    _timer = Timer.periodic(const Duration(milliseconds: 2500), (Timer timer) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % adsImages.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            children: [
              CustomAdsWidget(
                adsImages: adsImages,
                currentIndex: _currentIndex,
                timer: _timer,
              ),
              Column(
                children: [
                  CustomSectionBar(sectionNname: 'Categories', function: () {}),
                  state.getCategoryState is SuccessState
                      ? SizedBox(
                    height: 270.h,
                    child: GridView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.getCategoryState?.data?.length ?? 0,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (context, index) {
                        var categoryItem = state.getCategoryState!.data![index];

                        return InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, Routes.productsScreenRoute, arguments: {
                              'id': categoryItem.id,
                              'isSubcategory': false,
                            });
                          },
                          child: CustomCategoryWidget(
                            category: categoryItem,
                          ),
                        );
                      },
                    )
                  )
                      : const Center(child: CircularProgressIndicator()),

                  SizedBox(height: 12.h),

                  CustomSectionBar(
                      sectionNname: 'Brands',
                      function: () {
                      }
                  ),


                  if (state.getBrandsState is LoadingState)
                    SizedBox(
                      height: 270.h,
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  else if (state.getBrandsState is ErrorState)
                    SizedBox(
                      height: 270.h,
                      child: Center(
                        child: Text(
                            (state.getBrandsState as ErrorState).error ?? "Error loading brands"
                        ),
                      ),
                    )
                  else if (state.getBrandsState is SuccessState)
                      Builder(
                          builder: (context) {
                            var brands = (state.getBrandsState as SuccessState<List<BrandModel>>).data ?? [];

                            if (brands.isEmpty) {
                              return SizedBox(
                                height: 270.h,
                                child: const Center(child: Text("No brands found")),
                              );
                            }

                            return SizedBox(
                              height: 270.h,
                              child: GridView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: brands.length,
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                ),
                                itemBuilder: (context, index) {
                                  var brand = brands[index];

                                  return InkWell(
                                    onTap: () {
                                      Navigator.pushNamed(context, Routes.productsScreenRoute, arguments: {
                                        'id': brand.id,
                                        'isBrand': true,
                                      });
                                    },
                                    child: CustomBrandWidget(
                                      imageUrl: brand.image ?? '',
                                      title: brand.name ?? '',
                                    ),
                                  );
                                },
                              ),
                            );
                          }
                      )
                    else
                      const SizedBox.shrink(), // Initial State

                ],
              )
            ],
          ),
        );
      },
    );
  }
}