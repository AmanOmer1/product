import 'package:flutter/material.dart';
import 'package:products/constants/app_colors.dart';
import 'package:products/constants/app_constants.dart';
import 'package:products/constants/app_textstyle.dart';

class ProductCard extends StatelessWidget {
  final String productName;
  final double productPrice;
  final VoidCallback ontap;
  final String productImage;
  const ProductCard({
    super.key,
    required this.productName,
    required this.productPrice,
    required this.ontap,
    required this.productImage,
  });

  @override
  Widget build(BuildContext context) {
    AppConstants appConstants = AppConstants();

    return InkWell(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(appConstants.widgetPadding),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColorsLightTheme().mainContainer,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ),
              height: 80,
              child: Center(
                child: Image(
                  fit: BoxFit.contain,
                  image: NetworkImage(productImage),
                ),
              ),
            ),
            Text(productName, style: AppTextstyle().mainText),
            SizedBox(height: appConstants.small),
            Text('Price:$productPrice '),
          ],
        ),
      ),
    );
  }
}
