import 'package:dio/dio.dart';

abstract class ProductDataSource {
  Future<Response> getProducts({String? categoryId, String? subcategoryId, String? brandId});
  Future<Response> addFav(String productId);
}