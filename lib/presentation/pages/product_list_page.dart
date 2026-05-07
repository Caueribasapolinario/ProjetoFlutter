import 'package:flutter/material.dart';
import '../viewmodels/product_viewmodel.dart';

class ProductListPage extends StatefulWidget {
  final ProductViewModel viewModel;

  const ProductListPage({super.key, required this.viewModel});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  @override
  void initState() {
    super.initState();
    // Inicia a busca dos produtos assim que a tela abre
    widget.viewModel.loadProducts();
    
    // Fica "escutando" as mudanças no ViewModel para atualizar a tela
    widget.viewModel.addListener(() {
      setState(() {}); 
    });
  }

  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loja FakeStore'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _buildBody(),
    );
  }

  // Função para decidir o que mostrar na tela com base no estado
  Widget _buildBody() {
    if (widget.viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (widget.viewModel.errorMessage != null) {
      return Center(
        child: Text(
          widget.viewModel.errorMessage!,
          style: const TextStyle(color: Colors.red),
        ),
      );
    }

    if (widget.viewModel.products.isEmpty) {
      return const Center(child: Text('Nenhum produto encontrado.'));
    }

    // Lista os produtos se a requisição deu certo
    return ListView.builder(
      itemCount: widget.viewModel.products.length,
      itemBuilder: (context, index) {
        final product = widget.viewModel.products[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            leading: Image.network(
              product.image,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'R\$ ${product.price.toStringAsFixed(2)}',
              style: const TextStyle(color: Colors.green, fontSize: 16),
            ),
          ),
        );
      },
    );
  }
}