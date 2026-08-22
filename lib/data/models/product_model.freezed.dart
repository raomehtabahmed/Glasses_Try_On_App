// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) {
  return _ProductModel.fromJson(json);
}

/// @nodoc
mixin _$ProductModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get brand => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  double get basePrice => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  String? get frameAssetForTryOn => throw _privateConstructorUsedError;
  List<LensOption> get lensOptions => throw _privateConstructorUsedError;
  Stock get stock => throw _privateConstructorUsedError;
  bool get isPublished => throw _privateConstructorUsedError;
  String? get shopId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  bool get isFeatured => throw _privateConstructorUsedError;
  int get soldCount => throw _privateConstructorUsedError;
  String? get frameShape => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductModelCopyWith<ProductModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductModelCopyWith<$Res> {
  factory $ProductModelCopyWith(
          ProductModel value, $Res Function(ProductModel) then) =
      _$ProductModelCopyWithImpl<$Res, ProductModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String brand,
      String description,
      String category,
      double basePrice,
      List<String> images,
      String? frameAssetForTryOn,
      List<LensOption> lensOptions,
      Stock stock,
      bool isPublished,
      String? shopId,
      DateTime? createdAt,
      DateTime? updatedAt,
      bool isFeatured,
      int soldCount,
      String? frameShape,
      String? gender});

  $StockCopyWith<$Res> get stock;
}

/// @nodoc
class _$ProductModelCopyWithImpl<$Res, $Val extends ProductModel>
    implements $ProductModelCopyWith<$Res> {
  _$ProductModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? brand = null,
    Object? description = null,
    Object? category = null,
    Object? basePrice = null,
    Object? images = null,
    Object? frameAssetForTryOn = freezed,
    Object? lensOptions = null,
    Object? stock = null,
    Object? isPublished = null,
    Object? shopId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isFeatured = null,
    Object? soldCount = null,
    Object? frameShape = freezed,
    Object? gender = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      basePrice: null == basePrice
          ? _value.basePrice
          : basePrice // ignore: cast_nullable_to_non_nullable
              as double,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      frameAssetForTryOn: freezed == frameAssetForTryOn
          ? _value.frameAssetForTryOn
          : frameAssetForTryOn // ignore: cast_nullable_to_non_nullable
              as String?,
      lensOptions: null == lensOptions
          ? _value.lensOptions
          : lensOptions // ignore: cast_nullable_to_non_nullable
              as List<LensOption>,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as Stock,
      isPublished: null == isPublished
          ? _value.isPublished
          : isPublished // ignore: cast_nullable_to_non_nullable
              as bool,
      shopId: freezed == shopId
          ? _value.shopId
          : shopId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isFeatured: null == isFeatured
          ? _value.isFeatured
          : isFeatured // ignore: cast_nullable_to_non_nullable
              as bool,
      soldCount: null == soldCount
          ? _value.soldCount
          : soldCount // ignore: cast_nullable_to_non_nullable
              as int,
      frameShape: freezed == frameShape
          ? _value.frameShape
          : frameShape // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $StockCopyWith<$Res> get stock {
    return $StockCopyWith<$Res>(_value.stock, (value) {
      return _then(_value.copyWith(stock: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductModelImplCopyWith<$Res>
    implements $ProductModelCopyWith<$Res> {
  factory _$$ProductModelImplCopyWith(
          _$ProductModelImpl value, $Res Function(_$ProductModelImpl) then) =
      __$$ProductModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String brand,
      String description,
      String category,
      double basePrice,
      List<String> images,
      String? frameAssetForTryOn,
      List<LensOption> lensOptions,
      Stock stock,
      bool isPublished,
      String? shopId,
      DateTime? createdAt,
      DateTime? updatedAt,
      bool isFeatured,
      int soldCount,
      String? frameShape,
      String? gender});

  @override
  $StockCopyWith<$Res> get stock;
}

/// @nodoc
class __$$ProductModelImplCopyWithImpl<$Res>
    extends _$ProductModelCopyWithImpl<$Res, _$ProductModelImpl>
    implements _$$ProductModelImplCopyWith<$Res> {
  __$$ProductModelImplCopyWithImpl(
      _$ProductModelImpl _value, $Res Function(_$ProductModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? brand = null,
    Object? description = null,
    Object? category = null,
    Object? basePrice = null,
    Object? images = null,
    Object? frameAssetForTryOn = freezed,
    Object? lensOptions = null,
    Object? stock = null,
    Object? isPublished = null,
    Object? shopId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isFeatured = null,
    Object? soldCount = null,
    Object? frameShape = freezed,
    Object? gender = freezed,
  }) {
    return _then(_$ProductModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      basePrice: null == basePrice
          ? _value.basePrice
          : basePrice // ignore: cast_nullable_to_non_nullable
              as double,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      frameAssetForTryOn: freezed == frameAssetForTryOn
          ? _value.frameAssetForTryOn
          : frameAssetForTryOn // ignore: cast_nullable_to_non_nullable
              as String?,
      lensOptions: null == lensOptions
          ? _value._lensOptions
          : lensOptions // ignore: cast_nullable_to_non_nullable
              as List<LensOption>,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as Stock,
      isPublished: null == isPublished
          ? _value.isPublished
          : isPublished // ignore: cast_nullable_to_non_nullable
              as bool,
      shopId: freezed == shopId
          ? _value.shopId
          : shopId // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isFeatured: null == isFeatured
          ? _value.isFeatured
          : isFeatured // ignore: cast_nullable_to_non_nullable
              as bool,
      soldCount: null == soldCount
          ? _value.soldCount
          : soldCount // ignore: cast_nullable_to_non_nullable
              as int,
      frameShape: freezed == frameShape
          ? _value.frameShape
          : frameShape // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductModelImpl implements _ProductModel {
  const _$ProductModelImpl(
      {required this.id,
      required this.name,
      required this.brand,
      required this.description,
      required this.category,
      required this.basePrice,
      required final List<String> images,
      this.frameAssetForTryOn,
      final List<LensOption> lensOptions = const <LensOption>[],
      required this.stock,
      this.isPublished = false,
      this.shopId,
      this.createdAt,
      this.updatedAt,
      this.isFeatured = false,
      this.soldCount = 0,
      this.frameShape,
      this.gender})
      : _images = images,
        _lensOptions = lensOptions;

  factory _$ProductModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String brand;
  @override
  final String description;
  @override
  final String category;
  @override
  final double basePrice;
  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final String? frameAssetForTryOn;
  final List<LensOption> _lensOptions;
  @override
  @JsonKey()
  List<LensOption> get lensOptions {
    if (_lensOptions is EqualUnmodifiableListView) return _lensOptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lensOptions);
  }

  @override
  final Stock stock;
  @override
  @JsonKey()
  final bool isPublished;
  @override
  final String? shopId;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  @JsonKey()
  final bool isFeatured;
  @override
  @JsonKey()
  final int soldCount;
  @override
  final String? frameShape;
  @override
  final String? gender;

  @override
  String toString() {
    return 'ProductModel(id: $id, name: $name, brand: $brand, description: $description, category: $category, basePrice: $basePrice, images: $images, frameAssetForTryOn: $frameAssetForTryOn, lensOptions: $lensOptions, stock: $stock, isPublished: $isPublished, shopId: $shopId, createdAt: $createdAt, updatedAt: $updatedAt, isFeatured: $isFeatured, soldCount: $soldCount, frameShape: $frameShape, gender: $gender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.basePrice, basePrice) ||
                other.basePrice == basePrice) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.frameAssetForTryOn, frameAssetForTryOn) ||
                other.frameAssetForTryOn == frameAssetForTryOn) &&
            const DeepCollectionEquality()
                .equals(other._lensOptions, _lensOptions) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.isPublished, isPublished) ||
                other.isPublished == isPublished) &&
            (identical(other.shopId, shopId) || other.shopId == shopId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isFeatured, isFeatured) ||
                other.isFeatured == isFeatured) &&
            (identical(other.soldCount, soldCount) ||
                other.soldCount == soldCount) &&
            (identical(other.frameShape, frameShape) ||
                other.frameShape == frameShape) &&
            (identical(other.gender, gender) || other.gender == gender));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      brand,
      description,
      category,
      basePrice,
      const DeepCollectionEquality().hash(_images),
      frameAssetForTryOn,
      const DeepCollectionEquality().hash(_lensOptions),
      stock,
      isPublished,
      shopId,
      createdAt,
      updatedAt,
      isFeatured,
      soldCount,
      frameShape,
      gender);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      __$$ProductModelImplCopyWithImpl<_$ProductModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductModelImplToJson(
      this,
    );
  }
}

abstract class _ProductModel implements ProductModel {
  const factory _ProductModel(
      {required final String id,
      required final String name,
      required final String brand,
      required final String description,
      required final String category,
      required final double basePrice,
      required final List<String> images,
      final String? frameAssetForTryOn,
      final List<LensOption> lensOptions,
      required final Stock stock,
      final bool isPublished,
      final String? shopId,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final bool isFeatured,
      final int soldCount,
      final String? frameShape,
      final String? gender}) = _$ProductModelImpl;

  factory _ProductModel.fromJson(Map<String, dynamic> json) =
      _$ProductModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get brand;
  @override
  String get description;
  @override
  String get category;
  @override
  double get basePrice;
  @override
  List<String> get images;
  @override
  String? get frameAssetForTryOn;
  @override
  List<LensOption> get lensOptions;
  @override
  Stock get stock;
  @override
  bool get isPublished;
  @override
  String? get shopId;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  bool get isFeatured;
  @override
  int get soldCount;
  @override
  String? get frameShape;
  @override
  String? get gender;
  @override
  @JsonKey(ignore: true)
  _$$ProductModelImplCopyWith<_$ProductModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LensOption _$LensOptionFromJson(Map<String, dynamic> json) {
  return _LensOption.fromJson(json);
}

/// @nodoc
mixin _$LensOption {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get priceModifier => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LensOptionCopyWith<LensOption> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LensOptionCopyWith<$Res> {
  factory $LensOptionCopyWith(
          LensOption value, $Res Function(LensOption) then) =
      _$LensOptionCopyWithImpl<$Res, LensOption>;
  @useResult
  $Res call(
      {String id, String name, double priceModifier, String? description});
}

/// @nodoc
class _$LensOptionCopyWithImpl<$Res, $Val extends LensOption>
    implements $LensOptionCopyWith<$Res> {
  _$LensOptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? priceModifier = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      priceModifier: null == priceModifier
          ? _value.priceModifier
          : priceModifier // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LensOptionImplCopyWith<$Res>
    implements $LensOptionCopyWith<$Res> {
  factory _$$LensOptionImplCopyWith(
          _$LensOptionImpl value, $Res Function(_$LensOptionImpl) then) =
      __$$LensOptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String name, double priceModifier, String? description});
}

/// @nodoc
class __$$LensOptionImplCopyWithImpl<$Res>
    extends _$LensOptionCopyWithImpl<$Res, _$LensOptionImpl>
    implements _$$LensOptionImplCopyWith<$Res> {
  __$$LensOptionImplCopyWithImpl(
      _$LensOptionImpl _value, $Res Function(_$LensOptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? priceModifier = null,
    Object? description = freezed,
  }) {
    return _then(_$LensOptionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      priceModifier: null == priceModifier
          ? _value.priceModifier
          : priceModifier // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LensOptionImpl implements _LensOption {
  const _$LensOptionImpl(
      {required this.id,
      required this.name,
      required this.priceModifier,
      this.description});

  factory _$LensOptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$LensOptionImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final double priceModifier;
  @override
  final String? description;

  @override
  String toString() {
    return 'LensOption(id: $id, name: $name, priceModifier: $priceModifier, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LensOptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.priceModifier, priceModifier) ||
                other.priceModifier == priceModifier) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, priceModifier, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LensOptionImplCopyWith<_$LensOptionImpl> get copyWith =>
      __$$LensOptionImplCopyWithImpl<_$LensOptionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LensOptionImplToJson(
      this,
    );
  }
}

abstract class _LensOption implements LensOption {
  const factory _LensOption(
      {required final String id,
      required final String name,
      required final double priceModifier,
      final String? description}) = _$LensOptionImpl;

  factory _LensOption.fromJson(Map<String, dynamic> json) =
      _$LensOptionImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  double get priceModifier;
  @override
  String? get description;
  @override
  @JsonKey(ignore: true)
  _$$LensOptionImplCopyWith<_$LensOptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Stock _$StockFromJson(Map<String, dynamic> json) {
  return _Stock.fromJson(json);
}

/// @nodoc
mixin _$Stock {
  int get quantity => throw _privateConstructorUsedError;
  String get sku => throw _privateConstructorUsedError;
  int get lowStockThreshold => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StockCopyWith<Stock> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockCopyWith<$Res> {
  factory $StockCopyWith(Stock value, $Res Function(Stock) then) =
      _$StockCopyWithImpl<$Res, Stock>;
  @useResult
  $Res call({int quantity, String sku, int lowStockThreshold});
}

/// @nodoc
class _$StockCopyWithImpl<$Res, $Val extends Stock>
    implements $StockCopyWith<$Res> {
  _$StockCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? sku = null,
    Object? lowStockThreshold = null,
  }) {
    return _then(_value.copyWith(
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      lowStockThreshold: null == lowStockThreshold
          ? _value.lowStockThreshold
          : lowStockThreshold // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StockImplCopyWith<$Res> implements $StockCopyWith<$Res> {
  factory _$$StockImplCopyWith(
          _$StockImpl value, $Res Function(_$StockImpl) then) =
      __$$StockImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int quantity, String sku, int lowStockThreshold});
}

/// @nodoc
class __$$StockImplCopyWithImpl<$Res>
    extends _$StockCopyWithImpl<$Res, _$StockImpl>
    implements _$$StockImplCopyWith<$Res> {
  __$$StockImplCopyWithImpl(
      _$StockImpl _value, $Res Function(_$StockImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantity = null,
    Object? sku = null,
    Object? lowStockThreshold = null,
  }) {
    return _then(_$StockImpl(
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      sku: null == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String,
      lowStockThreshold: null == lowStockThreshold
          ? _value.lowStockThreshold
          : lowStockThreshold // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StockImpl implements _Stock {
  const _$StockImpl(
      {required this.quantity, required this.sku, this.lowStockThreshold = 5});

  factory _$StockImpl.fromJson(Map<String, dynamic> json) =>
      _$$StockImplFromJson(json);

  @override
  final int quantity;
  @override
  final String sku;
  @override
  @JsonKey()
  final int lowStockThreshold;

  @override
  String toString() {
    return 'Stock(quantity: $quantity, sku: $sku, lowStockThreshold: $lowStockThreshold)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockImpl &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, quantity, sku, lowStockThreshold);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StockImplCopyWith<_$StockImpl> get copyWith =>
      __$$StockImplCopyWithImpl<_$StockImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StockImplToJson(
      this,
    );
  }
}

abstract class _Stock implements Stock {
  const factory _Stock(
      {required final int quantity,
      required final String sku,
      final int lowStockThreshold}) = _$StockImpl;

  factory _Stock.fromJson(Map<String, dynamic> json) = _$StockImpl.fromJson;

  @override
  int get quantity;
  @override
  String get sku;
  @override
  int get lowStockThreshold;
  @override
  @JsonKey(ignore: true)
  _$$StockImplCopyWith<_$StockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
