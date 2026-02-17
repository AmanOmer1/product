import 'package:flutter/material.dart';
import 'package:products/constants/app_constants.dart';
import 'package:products/constants/app_textstyle.dart';
import 'package:products/services/products_provider.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  final String productTile;
  final String productDescription;
  final double price;
  final int productID;
  const ProductScreen({
    super.key,
    required this.productTile,
    required this.productDescription,
    required this.price,
    required this.productID,
  });

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductsProvider>().fetchProductByID(widget.productID);
    });
  }

  AppConstants appConstants = AppConstants();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productTile, style: AppTextstyle().mainText),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(appConstants.mainScreenPadding),
        child: Consumer<ProductsProvider>(
          builder: (context, provider, child) => Column(
            children: [
              provider.productIsLoading
                  ? Center(child: CircularProgressIndicator())
                  : Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              appConstants.small,
                            ),
                          ),
                          child: Image(
                            image: NetworkImage(
                              provider.singleProduct!.images[0],
                            ),
                          ),
                        ),
                        SizedBox(height: appConstants.widgetPadding),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.productTile,
                              style: AppTextstyle().mainText,
                            ),
                            Text(widget.price.toString()),
                          ],
                        ),
                        SizedBox(height: appConstants.widgetPadding),
                        Text(
                          widget.productDescription,
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
