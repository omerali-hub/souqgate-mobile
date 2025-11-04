import 'package:dio/dio.dart';
import '../core/config.dart';

class Api {
  final Dio _dio;
  Api._(this._dio);

  static Future<Api> create() async {
    final cfg = await AppConfig.load();
    final dio = Dio(BaseOptions(
      baseUrl: cfg.baseUrl,
      headers: {'accept': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ));
    return Api._(dio);
  }

  Future<List<Product>> products() async {
    final res = await _dio.get('/products');
    final items = (res.data['items'] as List).cast<Map<String, dynamic>>();
    return items.map(Product.fromJson).toList();
  }
}

class Product {
  final int id;
  final String name;
  final num price;
  Product({required this.id, required this.name, required this.price});
  factory Product.fromJson(Map<String, dynamic> j) =>
      Product(id: j['id'] as int, name: j['name'] as String, price: j['price'] as num);
}
