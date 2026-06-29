import 'package:dio/dio.dart';

abstract class MainDataSource{
  Future<Response> getCategory();
  Future<Response> getFav();
  Future<Response> getSubCategory(String categoryId);
  Future<Response> getBrands();
}