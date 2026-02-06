import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';
import 'barcode_scanner_page.dart';
import 'product_details_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = false;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    if (!_isInitialized) {
      _loadProducts();
      _isInitialized = true;
    }
  }

  Future<void> _loadProducts() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final products = await ApiService.fetchProducts();
      if (!mounted) return;
      setState(() {
        _products = products;
        _filteredProducts = products;
      });
    } catch (e) {
      if (!mounted) return;
      _showErrorDialog(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _searchProducts(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredProducts = _products;
      });
    } else {
      setState(() {
        _filteredProducts = _products.where((product) {
          final searchTerm = query.toLowerCase();
          final productName = product.productName.toLowerCase();
          final productCode = product.productCode.toLowerCase();
          final description = product.description.toLowerCase();
          final shortDescription = product.shortDescription.toLowerCase();

          return productName.contains(searchTerm) ||
              productCode.contains(searchTerm) ||
              description.contains(searchTerm) ||
              shortDescription.contains(searchTerm);
        }).toList();
      });
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _scanBarcode(Product product) async {
    final scannedBarcode = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BarcodeScannerPage(product: product)),
    );

    if (scannedBarcode != null && scannedBarcode.isNotEmpty) {
      try {
        final success = await ApiService.updateProductBarcode(product.productId, scannedBarcode);

        if (success) {
          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                product.barcode.isEmpty
                    ? 'Barcode saved successfully'
                    : 'Barcode updated successfully',
              ),
              backgroundColor: Colors.green,
            ),
          );

          await _loadProducts();
          _searchProducts(_searchController.text);
        }
      } catch (e) {
        if (!mounted) return;
        _showErrorDialog(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadProducts, tooltip: 'Refresh'),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _searchProducts,
              decoration: InputDecoration(
                labelText: 'Search Products',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          _isLoading
              ? const Expanded(child: Center(child: CircularProgressIndicator()))
              : _filteredProducts.isEmpty
              ? Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inventory_2, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'No products found',
                          style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                )
              : Expanded(
                  child: ListView.builder(
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = _filteredProducts[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.deepPurple[100],
                            child: Text(
                              product.productCode.isNotEmpty && product.productCode.length >= 2
                                  ? product.productCode.substring(0, 2)
                                  : product.productId.toString().substring(0, 2),
                              style: const TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            product.productName,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(product.shortDescription),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(Icons.qr_code, size: 14, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Text(
                                    product.barcode.isEmpty ? 'No barcode' : product.barcode,
                                    style: TextStyle(
                                      color: product.barcode.isEmpty ? Colors.orange : Colors.green,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.qr_code_scanner, color: Colors.deepPurple),
                            onPressed: () => _scanBarcode(product),
                            tooltip: 'Scan Barcode',
                          ),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailsPage(product: product),
                              ),
                            );
                            // Refresh list when returning in case changes were made
                            _loadProducts();
                          },
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
