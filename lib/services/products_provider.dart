import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:products/constants/app_urls.dart';
import 'package:products/models/product_model.dart';
import 'package:products/models/singel_product.dart';

class ProductsProvider extends ChangeNotifier {
  bool isProductLoading = false;
  String? error;
  List<ProductModel> productList = [];
  AppUrls appUrls = AppUrls();
  Future<void> fetchProducts() async {
    isProductLoading = true;
    error = null;
    notifyListeners();
    try {
      final uri = Uri.parse('${appUrls.baseUrl}/products');
      log(uri.toString());

      final response = await http.get(uri);
      log(response.toString());
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List prodcutList = data['products'];
        log(prodcutList.length.toString());
        productList = prodcutList
            .map((json) => ProductModel.fromJson(json))
            .toList();
      }
    } catch (e) {
      print(e.toString());
      error = e.toString();
    }
    isProductLoading = false;
    notifyListeners();
  }

  bool productIsLoading = true;
  String? productError;
  SingleProduct? singleProduct;
  Future<void> fetchProductByID(int id) async {
    productIsLoading = true;
    productError = null;
    notifyListeners();
    try {
      final uri = Uri.parse('https://dummyjson.com/products/$id');
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final Map<String, dynamic> product = json.decode(response.body);
        singleProduct = SingleProduct.fromMap(product);
      }
    } catch (e) {
      productError = 'Server error : $e';
    }
    productIsLoading = false;
    notifyListeners();
  }
}
