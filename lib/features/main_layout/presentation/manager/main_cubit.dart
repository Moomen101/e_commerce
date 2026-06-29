import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/core/api_response/api_response.dart';
import 'package:ecommerce_app/core/base_state/base_state.dart';
import 'package:ecommerce_app/features/main_layout/data/models/category_response.dart';
import 'package:ecommerce_app/features/main_layout/data/repo/repo.dart';
import 'package:ecommerce_app/features/products_screen/domain/entity/product_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'main_state.dart';

@injectable
class MainCubit extends Cubit<MainState> {
  MainCubit(this._repo) : super(MainState());

  final MainRepo _repo;

  Future<void> getCategory() async {
    emit(state.copyWith(getCategoryState: LoadingState()));
    var result = await _repo.getCategory();
    switch (result) {
      case Success<List<CategoryModel>> s:
        var categories = s.data ?? [];
        emit(state.copyWith(getCategoryState: SuccessState(data: categories)));

        if (categories.isNotEmpty) {
          getSubCategories(categories[0].id ?? '');
        }
      case Error<List<CategoryModel>> e:
        emit(state.copyWith(getCategoryState: ErrorState(error: e.error)));
      default:
        emit(state.copyWith(
            getCategoryState: ErrorState(error: "Unknown error")));
    }
  }

  Future<void> getFav() async {
    emit(state.copyWith(getFavState: LoadingState()));

    var result = await _repo.getFav();

    switch (result) {
      case Success<List<ProductEntity>> s:
        emit(state.copyWith(getFavState: SuccessState(data: s.data ?? [])));
      case Error<List<ProductEntity>> e:
        emit(state.copyWith(getFavState: ErrorState(error: e.error)));
      default:
        emit(state.copyWith(getFavState: ErrorState(error: "Unknown error")));
    }
  }

  Future<void> getSubCategories(String categoryId) async {
    print("🚨 TRYING TO FETCH SUBCATEGORIES FOR ID: $categoryId");
    emit(state.copyWith(getSubCategoryState: LoadingState()));

    var result = await _repo.getSubCategory(categoryId);

    switch (result) {
      case Success<List<SubCategoryModel>> s:
        emit(state.copyWith(
            getSubCategoryState: SuccessState(data: s.data ?? [])));
      case Error<List<SubCategoryModel>> e:
        emit(state.copyWith(getSubCategoryState: ErrorState(error: e.error)));
      default:
        emit(state.copyWith(
            getSubCategoryState: ErrorState(error: "Unknown error")));
    }
  }

  int selectedCategoryIndex = 0;

  void changeCategory(int index, String categoryId) {
    selectedCategoryIndex = index;
    emit(state.copyWith());

    getSubCategories(categoryId);
  }
  Future<void> getBrands() async {
    emit(state.copyWith(getBrandsState: LoadingState()));

    var result = await _repo.getBrands();

    switch (result) {
      case Success<List<BrandModel>> s:
        emit(state.copyWith(getBrandsState: SuccessState(data: s.data ?? [])));
      case Error<List<BrandModel>> e:
        emit(state.copyWith(getBrandsState: ErrorState(error: e.error)));
      default:
        emit(state.copyWith(getBrandsState: ErrorState(error: "Unknown error")));
    }
  }
}
