import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.0.143:8056';
  static const String authToken = 'AAKv73dkIV8DfAIA5vEt3eXVdIebzmBW';

  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $authToken',
  };

  // Helper to parse response and handle different structures
  static List<Product> _parseProducts(dynamic responseBody) {
    try {
      if (responseBody is String) {
        final decoded = json.decode(responseBody);
        return _parseProducts(decoded);
      }

      if (responseBody is List) {
        return responseBody.map((item) {
          if (item is Map<String, dynamic>) {
            return Product.fromJson(item);
          }
          return Product.fromJson({});
        }).toList();
      }

      if (responseBody is Map<String, dynamic>) {
        // Check for nested "data" field
        if (responseBody.containsKey('data')) {
          final data = responseBody['data'];
          if (data is List) {
            return data.map((item) {
              if (item is Map<String, dynamic>) {
                return Product.fromJson(item);
              }
              return Product.fromJson({});
            }).toList();
          } else if (data is Map<String, dynamic>) {
            return [Product.fromJson(data)];
          }
        }

        // Single product response
        return [Product.fromJson(responseBody)];
      }

      return [];
    } catch (e) {
      throw FormatException('Failed to parse products: $e');
    }
  }

  // Fetch all products
  static Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/items/products?limit=-1'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        return _parseProducts(response.body);
      } else {
        throw Exception('Failed to load products: ${response.statusCode} - ${response.body}');
      }
    } on SocketException {
      throw Exception('Unable to connect to server. Please check your connection.');
    } on FormatException catch (e) {
      throw Exception('Invalid response format: $e');
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  // Fetch single product by ID
  static Future<Product?> fetchProductById(int productId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/items/products/$productId'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (decoded is Map<String, dynamic>) {
          return Product.fromJson(decoded);
        }
        return null;
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Failed to load product: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Unable to connect to server.');
    } catch (e) {
      throw Exception('Error fetching product: $e');
    }
  }

  // Update product barcode (Directus PATCH)
  static Future<bool> updateProductBarcode(int productId, String barcode) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/items/products/$productId'),
        headers: _headers,
        body: json.encode({'barcode': barcode}),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return true;
      } else if (response.statusCode == 202) {
        // Directus might return 202 for accepted changes
        return true;
      } else {
        throw Exception('Failed to update barcode: ${response.statusCode} - ${response.body}');
      }
    } on SocketException {
      throw Exception('Unable to connect to server.');
    } catch (e) {
      throw Exception('Error updating barcode: $e');
    }
  }

  // Search products
  static Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/items/products?search=$query'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        return _parseProducts(response.body);
      } else {
        throw Exception('Failed to search products: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Unable to connect to server.');
    } catch (e) {
      throw Exception('Error searching products: $e');
    }
  }
}
