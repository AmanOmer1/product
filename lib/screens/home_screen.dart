import 'package:flutter/material.dart';
import 'package:products/constants/app_constants.dart';
import 'package:products/screens/product_screen.dart';
import 'package:products/services/products_provider.dart';
import 'package:products/widgets/product_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductsProvider>().fetchProducts();
    });
  }

  AppConstants appConstants = AppConstants();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: Padding(
        padding: EdgeInsetsGeometry.all(appConstants.mainScreenPadding),
        child: Consumer<ProductsProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                TextFormField(),
                SizedBox(height: appConstants.mainWidgetSpace),
                provider.isProductLoading
                    ? Center(child: CircularProgressIndicator())
                    :
                      // RefreshIndicator(
                      //     onRefresh: () async {
                      //       await provider.fetchProducts();
                      //     },
                      //     child:
                      Expanded(
                        child: GridView.builder(
                          shrinkWrap: true,
                          itemCount: 10,
                          itemBuilder: (context, productIndex) {
                            final product = provider.productList[productIndex];
                            final productID = product.id;

                            return ProductCard(
                              productName: product.title,
                              productPrice: product.price,

                              ontap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProductScreen(
                                      productTile: product.title,
                                      productDescription: product.description,
                                      price: product.price,
                                      productID: productID,
                                    ),
                                  ),
                                );
                              },
                              productImage: product.images[0],
                            );
                          },
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                mainAxisSpacing: appConstants.small,
                                crossAxisSpacing: appConstants.small,
                                crossAxisCount: 2,
                              ),
                        ),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}
