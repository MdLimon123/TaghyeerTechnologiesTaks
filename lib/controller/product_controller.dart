import 'package:dio/dio.dart';
import 'package:flutter_extension/data/api/api_checker.dart';
import 'package:flutter_extension/data/model/product_model.dart';
import 'package:flutter_extension/data/repo/product_repo.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final ProductRepo productRepo;

  ProductController({required this.productRepo});

  List<ProductModel> _products = [];
  List<ProductModel> get products => _products;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isPaginationLoading = false;
  bool get isPaginationLoading => _isPaginationLoading;

  bool _hasError = false;
  bool get hasError => _hasError;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  int _total = 0;
  int _skip = 0;
  static const int _limit = 10;

  bool get hasMore => _products.length < _total;

  @override
  void onInit() {
    super.onInit();
    getProducts();
  }

  Future<void> getProducts({bool refresh = false}) async {
    if (refresh) {
      _skip = 0;
      _products = [];
    }

    _isLoading = true;
    _hasError = false;
    _errorMessage = '';
    update();

    try {
      final response = await productRepo.getProducts(limit: _limit, skip: _skip);
      _products = response.products;
      _total = response.total;
      _skip = _products.length;
    } on DioException catch (e) {
      _hasError = true;
      if (e.type == DioExceptionType.connectionError) {
        _errorMessage = 'No internet connection';
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        _errorMessage = 'Server is taking too long to respond';
      } else {
        _errorMessage = 'Failed to load products';
      }
      ApiChecker.checkApi(e);
    } finally {
      _isLoading = false;
      update();
    }
  }

  Future<void> loadMore() async {
    if (_isPaginationLoading || !hasMore) return;

    _isPaginationLoading = true;
    update();

    try {
      final response = await productRepo.getProducts(limit: _limit, skip: _skip);
      _products.addAll(response.products);
      _total = response.total;
      _skip = _products.length;
    } on DioException catch (e) {
      ApiChecker.checkApi(e);
    } finally {
      _isPaginationLoading = false;
      update();
    }
  }
}
