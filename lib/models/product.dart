class Product {
  final int productId;
  String barcode;
  final double costPerUnit;
  final DateTime? createdAt;
  final String dateAdded;
  final String description;
  final double? estimatedExtendedCost;
  final double? estimatedUnitCost;
  final dynamic externalId;
  final int isActive;
  final DateTime lastUpdated;
  final dynamic maintainingQuantity;
  final dynamic parentId;
  final double pricePerUnit;
  final double priceA;
  final double priceB;
  final double priceC;
  final dynamic priceD;
  final dynamic priceE;
  final int productBrand;
  final int productCategory;
  final dynamic productClass;
  final String productCode;
  final String productName;
  final dynamic productImage;
  final dynamic productSection;
  final dynamic productSegment;
  final dynamic productShelfLife;
  final dynamic productType;
  final dynamic productWeight;
  final String shortDescription;
  final int unitOfMeasurement;
  final int unitOfMeasurementCount;

  Product({
    required this.productId,
    this.barcode = '',
    required this.costPerUnit,
    this.createdAt,
    required this.dateAdded,
    required this.description,
    this.estimatedExtendedCost,
    this.estimatedUnitCost,
    this.externalId,
    required this.isActive,
    required this.lastUpdated,
    this.maintainingQuantity,
    this.parentId,
    required this.pricePerUnit,
    required this.priceA,
    required this.priceB,
    required this.priceC,
    this.priceD,
    this.priceE,
    required this.productBrand,
    required this.productCategory,
    this.productClass,
    required this.productCode,
    required this.productName,
    this.productImage,
    this.productSection,
    this.productSegment,
    this.productShelfLife,
    this.productType,
    this.productWeight,
    required this.shortDescription,
    required this.unitOfMeasurement,
    required this.unitOfMeasurementCount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // Safely get string values
    String getString(dynamic value) {
      if (value == null) return '';
      return value.toString();
    }

    int getInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) {
        return int.tryParse(value) ?? 0;
      }
      return 0;
    }

    double getDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) {
        return double.tryParse(value) ?? 0.0;
      }
      return 0.0;
    }

    DateTime? getDateTime(dynamic value) {
      if (value == null) return null;
      if (value is DateTime) return value;
      if (value is String) {
        try {
          return DateTime.parse(value);
        } catch (e) {
          return null;
        }
      }
      return null;
    }

    return Product(
      productId: getInt(json['product_id']),
      barcode: getString(json['barcode']),
      costPerUnit: getDouble(json['cost_per_unit']),
      createdAt: getDateTime(json['created_at']),
      dateAdded: getString(json['date_added']),
      description: getString(json['description']),
      estimatedExtendedCost: json['estimated_extended_cost'] != null
          ? getDouble(json['estimated_extended_cost'])
          : null,
      estimatedUnitCost: json['estimated_unit_cost'] != null
          ? getDouble(json['estimated_unit_cost'])
          : null,
      externalId: json['external_id'],
      isActive: getInt(json['isActive']),
      lastUpdated: getDateTime(json['last_updated']) ?? DateTime.now(),
      maintainingQuantity: json['maintaining_quantity'],
      parentId: json['parent_id'],
      pricePerUnit: getDouble(json['price_per_unit']),
      priceA: getDouble(json['priceA']),
      priceB: getDouble(json['priceB']),
      priceC: getDouble(json['priceC']),
      priceD: json['priceD'],
      priceE: json['priceE'],
      productBrand: getInt(json['product_brand']),
      productCategory: getInt(json['product_category']),
      productClass: json['product_class'],
      productCode: getString(json['product_code']),
      productName: getString(json['product_name']),
      productImage: json['product_image'],
      productSection: json['product_section'],
      productSegment: json['product_segment'],
      productShelfLife: json['product_shelf_life'],
      productType: json['product_type'],
      productWeight: json['product_weight'],
      shortDescription: getString(json['short_description']),
      unitOfMeasurement: getInt(json['unit_of_measurement']),
      unitOfMeasurementCount: getInt(json['unit_of_measurement_count']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'barcode': barcode,
      'cost_per_unit': costPerUnit,
      'created_at': createdAt?.toIso8601String(),
      'date_added': dateAdded,
      'description': description,
      'estimated_extended_cost': estimatedExtendedCost,
      'estimated_unit_cost': estimatedUnitCost,
      'external_id': externalId,
      'isActive': isActive,
      'last_updated': lastUpdated.toIso8601String(),
      'maintaining_quantity': maintainingQuantity,
      'parent_id': parentId,
      'price_per_unit': pricePerUnit,
      'priceA': priceA,
      'priceB': priceB,
      'priceC': priceC,
      'priceD': priceD,
      'priceE': priceE,
      'product_brand': productBrand,
      'product_category': productCategory,
      'product_class': productClass,
      'product_code': productCode,
      'product_name': productName,
      'product_image': productImage,
      'product_section': productSection,
      'product_segment': productSegment,
      'product_shelf_life': productShelfLife,
      'product_type': productType,
      'product_weight': productWeight,
      'short_description': shortDescription,
      'unit_of_measurement': unitOfMeasurement,
      'unit_of_measurement_count': unitOfMeasurementCount,
    };
  }

  Product copyWith({String? barcode}) {
    return Product(
      productId: productId,
      barcode: barcode ?? this.barcode,
      costPerUnit: costPerUnit,
      createdAt: createdAt,
      dateAdded: dateAdded,
      description: description,
      estimatedExtendedCost: estimatedExtendedCost,
      estimatedUnitCost: estimatedUnitCost,
      externalId: externalId,
      isActive: isActive,
      lastUpdated: DateTime.now(),
      maintainingQuantity: maintainingQuantity,
      parentId: parentId,
      pricePerUnit: pricePerUnit,
      priceA: priceA,
      priceB: priceB,
      priceC: priceC,
      priceD: priceD,
      priceE: priceE,
      productBrand: productBrand,
      productCategory: productCategory,
      productClass: productClass,
      productCode: productCode,
      productName: productName,
      productImage: productImage,
      productSection: productSection,
      productSegment: productSegment,
      productShelfLife: productShelfLife,
      productType: productType,
      productWeight: productWeight,
      shortDescription: shortDescription,
      unitOfMeasurement: unitOfMeasurement,
      unitOfMeasurementCount: unitOfMeasurementCount,
    );
  }
}
