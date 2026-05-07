import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'data/datasources/product_remote_datasource.dart';
import 'data/repositories/product_repository_impl.dart';
import 'presentation/pages/product_list_page.dart';
import 'presentation/viewmodels/product_viewmodel.dart';

void main() {
  // 1. Instanciamos as dependências (Injeção de Dependência Manual)
  final client = http.Client();
  final dataSource = ProductRemoteDataSource(client);
  final repository = ProductRepositoryImpl(dataSource);
  final viewModel = ProductViewModel(repository);

  // 2. Rodamos o app passando o ViewModel já configurado
  runApp(MyApp(viewModel: viewModel));
}

class MyApp extends StatelessWidget {
  final ProductViewModel viewModel;

  const MyApp({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Produtos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Chamamos a nossa página passando o ViewModel para ela
      home: ProductListPage(viewModel: viewModel), 
    );
  }
}