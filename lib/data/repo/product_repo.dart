import 'package:flutter_extension/data/api/api_client.dart';
import 'package:flutter_extension/data/api/api_constant.dart';
import 'package:flutter_extension/data/model/product_model.dart';

class ProductRepo {
  final ApiClient apiClient;

  ProductRepo({required this.apiClient});

  Future<ProductListResponse> getProducts({int limit = 10, int skip = 0}) async {
    final response = await apiClient.getData(
      ApiConstant.PRODUCTS,
      query: {'limit': limit, 'skip': skip},
    );
    return ProductListResponse.fromJson(response.data);
  }

  Future<ProductModel> getProductDetail(int id) async {
    final response = await apiClient.getData('${ApiConstant.PRODUCTS}/$id');
    return ProductModel.fromJson(response.data);
  }
}
