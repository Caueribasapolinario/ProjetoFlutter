import 'package:flutter/foundation.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/i_product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final IProductRepository repository;
  
  List<Product> products = [];
  bool isLoading = false;
  String? errorMessage;

  ProductViewModel(this.repository);

  Future<void> loadProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await repository.getProducts();
    } catch (e) {
      errorMessage = 'Erro ao buscar produtos. Verifique sua conexão.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}