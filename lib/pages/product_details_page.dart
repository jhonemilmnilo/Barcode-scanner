import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';
import 'barcode_scanner_page.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;

  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  late Product _product;

  @override
  void initState() {
    super.initState();
    _product = widget.product;
  }

  Future<void> _scanBarcode() async {
    final scannedBarcode = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BarcodeScannerPage(product: _product)),
    );

    if (scannedBarcode != null && scannedBarcode.isNotEmpty) {
      try {
        final success = await ApiService.updateProductBarcode(_product.productId, scannedBarcode);

        if (success) {
          if (!mounted) return;

          setState(() {
            _product = _product.copyWith(barcode: scannedBarcode);
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Barcode updated successfully'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            tooltip: 'Done',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.deepPurple[700]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _product.productName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _product.shortDescription,
                    style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.9)),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Code: ${_product.productCode}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('Barcode Information'),
            _buildDetailCard([
              _buildDetailRow(
                'Current Barcode',
                _product.barcode.isEmpty ? 'Not assigned' : _product.barcode,
                valueColor: _product.barcode.isEmpty ? Colors.orange : Colors.green,
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _scanBarcode,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: Text(_product.barcode.isEmpty ? 'Scan Barcode' : 'Update Barcode'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple[50],
                    foregroundColor: Colors.deepPurple,
                  ),
                ),
              ),
            ]),
            const SizedBox(height: 20),
            _buildSectionTitle('Pricing'),
            _buildDetailCard([
              _buildDetailRow('Price per Unit', '\$${_product.pricePerUnit.toStringAsFixed(2)}'),
              _buildDetailRow('Cost per Unit', '\$${_product.costPerUnit.toStringAsFixed(2)}'),
              const Divider(height: 16),
              _buildDetailRow('Price A', '\$${_product.priceA.toStringAsFixed(2)}'),
              _buildDetailRow('Price B', '\$${_product.priceB.toStringAsFixed(2)}'),
              _buildDetailRow('Price C', '\$${_product.priceC.toStringAsFixed(2)}'),
            ]),
            const SizedBox(height: 20),
            _buildSectionTitle('Product Information'),
            _buildDetailCard([
              _buildDetailRow('Description', _product.description),
              _buildDetailRow('Category ID', _product.productCategory.toString()),
              _buildDetailRow('Brand ID', _product.productBrand.toString()),
              _buildDetailRow('UOM', _product.unitOfMeasurement.toString()),
              _buildDetailRow('UOM Count', _product.unitOfMeasurementCount.toString()),
            ]),
            const SizedBox(height: 20),
            _buildSectionTitle('System Information'),
            _buildDetailCard([
              _buildDetailRow('Product ID', _product.productId.toString()),
              _buildDetailRow('Date Added', _product.dateAdded),
              _buildDetailRow('Last Updated', _product.lastUpdated.toString().split('T')[0]),
              _buildDetailRow('Status', _product.isActive == 1 ? 'Active' : 'Inactive'),
            ]),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple),
      ),
    );
  }

  Widget _buildDetailCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: valueColor ?? Colors.black87,
              ),
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
