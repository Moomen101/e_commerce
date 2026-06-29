import 'package:dio/src/response.dart';
import 'package:ecommerce_app/core/services/dio_service.dart';
import 'package:ecommerce_app/features/products_screen/data/data_source/data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProductDataSource)
class ProductDataSourceImp implements ProductDataSource {
  final DioService _dioService;

  ProductDataSourceImp(this._dioService);

  @override
  Future<Response> getProducts({String? categoryId, String? subcategoryId, String? brandId}) {
    Map<String, dynamic> queryParams = {};

    if (categoryId != null) {
      queryParams["category[in]"] = categoryId;
    }
    if (subcategoryId != null) {
      queryParams["subcategory[in]"] = subcategoryId;
    }
    // ADD THIS FOR BRAND
    if (brandId != null) {
      queryParams["brand"] = brandId;
    }

    return _dioService.dio.get(
      "/products",
      queryParameters: queryParams,
    );
  }

  @override
  Future<Response> addFav(String productId) {
    return _dioService.dio.post("/wishlist", data: {"productId": productId});
  }
}
