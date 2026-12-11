import 'package:either_type/product_repository.dart';

void main() {
  fetchProduct();
}

void fetchProduct() async {
  final repository = ProductRepository();
  final result = await repository.fetchEitherProduct(10000);
  result.fold((error) => print(error), (product) => print(product));
}
