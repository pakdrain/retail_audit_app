import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:provider/provider.dart';

import '../../controller/product_controller.dart';
import '../../models/product_models.dart';
 // Import your Products model

class SearchableProductDropdown extends StatefulWidget {
  final TextEditingController productNameController;
  final Function(Products?) onProductSelected;

  const SearchableProductDropdown({
    Key? key,
    required this.productNameController,
    required this.onProductSelected,
  }) : super(key: key);

  @override
  _SearchableProductDropdownState createState() => _SearchableProductDropdownState();
}

class _SearchableProductDropdownState extends State<SearchableProductDropdown> {
  @override
  Widget build(BuildContext context) {
    return DropdownSearch<Products>(
      popupProps: PopupProps.menu(
        showSearchBox: true,
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            labelText: "Search Product",
            border: OutlineInputBorder(),
          ),
        ),
      ),
      asyncItems: (String filter) async {
        final productProvider = context.read<ProductController>();
        return await productProvider.getAllProduct(query: filter);
      },
      itemAsString: (Products product) => product.itemDesc ?? '',
      onChanged: (Products? newValue) {
        if (newValue != null) {
          widget.productNameController.text = newValue.itemDesc ?? '';
          widget.onProductSelected(newValue);
        }
      },
      dropdownDecoratorProps: DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          hintText: "Select Product",
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          disabledBorder: UnderlineInputBorder(borderSide: BorderSide.none),
          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        ),
      ),
    );
  }
}
