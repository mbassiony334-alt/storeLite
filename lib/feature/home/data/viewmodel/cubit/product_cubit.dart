import 'package:bloc/bloc.dart';
import 'package:emcommercelite/feature/home/data/model/productModel.dart';
import 'package:emcommercelite/feature/home/data/repo/productRepo.dart';
import 'package:meta/meta.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());
  Future<void> getAllproduct() async {
    emit(ProductLoading());
    var respone = await ProductRepo.getAllProduct();
    print(respone);
    emit(ProductSuccess(products: respone));
  }
}
