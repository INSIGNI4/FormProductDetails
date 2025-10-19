import 'package:flutter/material.dart';
import '../models/product_data.dart';
class ResultDialog extends StatelessWidget {
  final ProductData productData;
  const ResultDialog({
    Key? key,
    required this.productData,
  }) : super(key: key);
  static void show(BuildContext context, ProductData userData) {
    showDialog(
      context: context,
      builder: (BuildContext context) => ResultDialog(productData: userData),
    );
  }
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Form Submitted Successfully'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: productData.toMap().entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text('${entry.key}: ${entry.value}'),
          );
        }).toList(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    );
  }

}