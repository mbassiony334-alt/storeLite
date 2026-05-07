import 'package:emcommercelite/feature/home/data/viewmodel/cubit/product_cubit.dart';
import 'package:emcommercelite/feature/home/presentation/widget/customCard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit()..getAllproduct(),

      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Products",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),

        body: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            /// LOADING
            if (state is ProductLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            /// SUCCESS
            else if (state is ProductSuccess) {
              /// EMPTY LIST
              if (state.products.isEmpty) {
                return const Center(
                  child: Text(
                    "No Products Found",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.all(12),

                child: GridView.builder(
                  itemCount: state.products.length,

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: .62,
                  ),

                  itemBuilder: (context, index) {
                    return CustomCard(product: state.products[index]);
                  },
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
