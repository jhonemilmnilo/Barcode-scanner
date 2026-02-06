import '../models/product.dart';

class ProductService {
  static final ProductService _instance = ProductService._internal();

  factory ProductService() {
    return _instance;
  }

  ProductService._internal();

  List<Product> _products = [];

  void initializeMockData() {
    _products = [
      Product(
        productId: 22007,
        barcode: '',
        costPerUnit: 19,
        createdAt: null,
        dateAdded: "2025-10-20",
        description: "BIGTIME BURGER MAYO 250G X 24 Pieces",
        estimatedExtendedCost: null,
        estimatedUnitCost: null,
        externalId: null,
        isActive: 1,
        lastUpdated: DateTime.parse("2025-10-20T05:54:11.000Z"),
        maintainingQuantity: null,
        parentId: null,
        pricePerUnit: 19,
        priceA: 19,
        priceB: 19.57,
        priceC: 19.57,
        priceD: null,
        priceE: null,
        productBrand: 18,
        productCategory: 173,
        productClass: null,
        productCode: "04431",
        productName: "BIGTIME BURGER MAYO 250G X 24",
        productImage: null,
        productSection: null,
        productSegment: null,
        productShelfLife: null,
        productType: null,
        productWeight: null,
        shortDescription: "BT BRGR MAYO 250G",
        unitOfMeasurement: 1,
        unitOfMeasurementCount: 1,
      ),
      Product(
        productId: 22008,
        barcode: '123456789',
        costPerUnit: 25,
        createdAt: DateTime.parse("2025-10-21"),
        dateAdded: "2025-10-21",
        description: "CHEESE SLICES 200G X 12 Pieces",
        estimatedExtendedCost: null,
        estimatedUnitCost: null,
        externalId: null,
        isActive: 1,
        lastUpdated: DateTime.parse("2025-10-21T10:30:00.000Z"),
        maintainingQuantity: null,
        parentId: null,
        pricePerUnit: 25,
        priceA: 25,
        priceB: 26,
        priceC: 26,
        priceD: null,
        priceE: null,
        productBrand: 18,
        productCategory: 173,
        productClass: null,
        productCode: "04432",
        productName: "CHEESE SLICES 200G",
        productImage: null,
        productSection: null,
        productSegment: null,
        productShelfLife: null,
        productType: null,
        productWeight: null,
        shortDescription: "CHEESE SLICES 200G",
        unitOfMeasurement: 1,
        unitOfMeasurementCount: 1,
      ),
      Product(
        productId: 22009,
        barcode: '',
        costPerUnit: 15,
        createdAt: DateTime.parse("2025-10-22"),
        dateAdded: "2025-10-22",
        description: "TOMATO SAUCE 500ML X 12 Pieces",
        estimatedExtendedCost: null,
        estimatedUnitCost: null,
        externalId: null,
        isActive: 1,
        lastUpdated: DateTime.parse("2025-10-22T08:15:00.000Z"),
        maintainingQuantity: null,
        parentId: null,
        pricePerUnit: 15,
        priceA: 15,
        priceB: 16,
        priceC: 16,
        priceD: null,
        priceE: null,
        productBrand: 19,
        productCategory: 174,
        productClass: null,
        productCode: "04433",
        productName: "TOMATO SAUCE 500ML",
        productImage: null,
        productSection: null,
        productSegment: null,
        productShelfLife: null,
        productType: null,
        productWeight: null,
        shortDescription: "TOMATO SAUCE 500ML",
        unitOfMeasurement: 1,
        unitOfMeasurementCount: 1,
      ),
      Product(
        productId: 22010,
        barcode: '987654321',
        costPerUnit: 30,
        createdAt: DateTime.parse("2025-10-23"),
        dateAdded: "2025-10-23",
        description: "MUSTARD 250G X 24 Pieces",
        estimatedExtendedCost: null,
        estimatedUnitCost: null,
        externalId: null,
        isActive: 1,
        lastUpdated: DateTime.parse("2025-10-23T14:45:00.000Z"),
        maintainingQuantity: null,
        parentId: null,
        pricePerUnit: 30,
        priceA: 30,
        priceB: 31.50,
        priceC: 31.50,
        priceD: null,
        priceE: null,
        productBrand: 18,
        productCategory: 173,
        productClass: null,
        productCode: "04434",
        productName: "MUSTARD 250G",
        productImage: null,
        productSection: null,
        productSegment: null,
        productShelfLife: null,
        productType: null,
        productWeight: null,
        shortDescription: "MUSTARD 250G",
        unitOfMeasurement: 1,
        unitOfMeasurementCount: 1,
      ),
    ];
  }

  List<Product> getProducts() {
    return _products;
  }

  List<Product> searchProducts(String query) {
    if (query.isEmpty) {
      return _products;
    }
    return _products.where((product) {
      final searchTerm = query.toLowerCase();
      return product.productName.toLowerCase().contains(searchTerm) ||
          product.productCode.toLowerCase().contains(searchTerm) ||
          product.description.toLowerCase().contains(searchTerm) ||
          product.shortDescription.toLowerCase().contains(searchTerm);
    }).toList();
  }

  Product? getProductById(int productId) {
    try {
      return _products.firstWhere((product) => product.productId == productId);
    } catch (e) {
      return null;
    }
  }

  void updateProductBarcode(int productId, String newBarcode) {
    final index = _products.indexWhere((product) => product.productId == productId);
    if (index != -1) {
      _products[index] = _products[index].copyWith(barcode: newBarcode);
    }
  }

  int getProductCount() {
    return _products.length;
  }
}
