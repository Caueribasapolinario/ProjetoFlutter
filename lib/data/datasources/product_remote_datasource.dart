import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final http.Client client;
  ProductRemoteDataSource(this.client);

  Future<List<ProductModel>> fetchProducts() async {
    final response = await client.get(Uri.parse('https://fakestoreapi.com/products'));

    if (response.statusCode == 200) {
      final List jsonList = json.decode(response.body);
      return jsonList.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      throw Exception('Falha ao carregar produtos'); // Trate o erro adequadamente (Core)
    }
  }
}