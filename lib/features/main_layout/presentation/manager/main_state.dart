part of 'main_cubit.dart';

class MainState {
  BaseState<List<CategoryModel>>? getCategoryState;
  BaseState<List<ProductEntity>>? getFavState;
  BaseState<List<SubCategoryModel>>? getSubCategoryState;
  BaseState<List<BrandModel>>? getBrandsState;
  MainState({
    this.getCategoryState,
    this.getFavState,
    this.getSubCategoryState,
    this.getBrandsState,
  });

  MainState copyWith({
    BaseState<List<CategoryModel>>? getCategoryState,
    BaseState<List<ProductEntity>>? getFavState,
    BaseState<List<SubCategoryModel>>? getSubCategoryState,
    BaseState<List<BrandModel>>? getBrandsState,
  }) {
    return MainState(
      getCategoryState: getCategoryState ?? this.getCategoryState,
      getFavState: getFavState ?? this.getFavState,
      getSubCategoryState: getSubCategoryState ?? this.getSubCategoryState,
      getBrandsState: getBrandsState ?? this.getBrandsState,
    );
  }
}
