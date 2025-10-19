import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/product_form_fields.dart';
import '../widgets/product_result_dialog.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({Key? key}) : super(key: key);
  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}
class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _productNameController = TextEditingController();
  final _serialNumberController = TextEditingController();
  final _priceController = TextEditingController();
  String _selectedCategory = 'Electronics,';
  @override
  void dispose() {

    _productNameController.dispose();
    _serialNumberController.dispose();
    _priceController.dispose();
    super.dispose();
  }
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final productData = ProductData.fromControllers(


        productName: _productNameController.text,
        serialNumber: _serialNumberController.text,
        price: int.parse(_priceController.text),
        category: _selectedCategory,
      );
      ResultDialog.show(context, productData);
    }
  }

  String? _validateProductName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the product name';
    }
    return null;
  }
  String? _validateSerialNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the serial number';
    }
    // if (!value.contains('@')) {
    //   return 'Please enter a valid serial number';
    // }

    return null;
  }
  String? _validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the product price';
    }
    return null;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Registration Form'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextFormField(
                controller: _productNameController,
                labelText: 'Product Name',
                prefixIcon: Icons.production_quantity_limits,
                validator: _validateProductName,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: _serialNumberController,
                labelText: 'Serial Number',
                prefixIcon: Icons.barcode_reader,
                keyboardType: TextInputType.emailAddress,

                validator: _validateSerialNumber,
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: _priceController,
                labelText: 'Price',
                prefixIcon: Icons.price_change_sharp,
                keyboardType: TextInputType.phone,
                validator: _validatePrice,
              ),
              const SizedBox(height: 16),
              CategoryRadioGroup(
                selectedCategory: _selectedCategory,
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Submit',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

