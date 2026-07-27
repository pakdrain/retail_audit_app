import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/product_controller.dart';

import 'package:searchable_paginated_dropdown/searchable_paginated_dropdown.dart';

import '../../models/product_models.dart';




class MyAlertDialogues {
  static simpleCupertinoDialogue(
      {required BuildContext context,
        required String title,
        String? cancel,
        String? yes,
        TextEditingController? controller,
        void Function()? onYes}) {
    return showCupertinoDialog(
      context: context,
      builder: (_) {
        return CupertinoAlertDialog(
          title: Text(
            title,
            style:
            TextStyle(fontSize: 11,
                fontWeight: FontWeight.w500,
                color: ConstColors.black
            ),
          ),
          content: controller != null
              ? Material(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: TextFormField(
                controller: controller,
                style:  TextStyle(fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: ConstColors.black
                ),
                maxLines: 20,
                minLines: 6,
                decoration: InputDecoration(
                  hintText: 'Why do you want to delete it?.Explain',
                  hintStyle:  TextStyle(fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: ConstColors.greyColor
                  ),
                ),
              ),
            ),
          )
              : const SizedBox.shrink(),
          actions: [
            CupertinoDialogAction(
              child: Text(
                cancel ?? 'No',
                style:  TextStyle(fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: ConstColors.greyColor
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            CupertinoDialogAction(
              onPressed: onYes,
              child: Text(
                yes ?? 'Yes',
                style:  TextStyle(fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: ConstColors.redColor
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  static simpleSuccessDialogue(
      {required BuildContext context,
        required bool isSuccess,
        void Function()? onYes,required isloading}) {
    return showCupertinoDialog(
        context: context,
        builder: (_) {
          return CupertinoAlertDialog(
            title: Icon(
              isSuccess ? Icons.check_circle : Icons.cancel,
              size: 40,
              color: isSuccess ? ConstColors.greenColor : ConstColors.redColor,
            ),
            content: Text(
              isSuccess ? "Success" : "Failure",
              style:  TextStyle(fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: ConstColors.black
              ),
            ),
            actions: [
              CupertinoDialogAction(
                child: Text(
                  'Ok',
                  style: TextStyle(fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: ConstColors.greyColor
                  ),
                ),
                onPressed: () {
                  // Get.to( FreezerNavHelper());
                },
              ),
              if (!isSuccess)
                CupertinoDialogAction(
                    onPressed: onYes,
                    child: Text(
                      'Try Again',
                      style:  TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: ConstColors.white
                      ),
                    )),
            ],
          );
        });
  }

  Widget myText({required String title, required String subtitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(0.0),
          child: Text(title,
            style: TextStyle(fontSize: 11,
                fontWeight: FontWeight.w500,
                color: ConstColors.black
            ),),
        ),
        SizedBox(
          width:100,
          child: Column(
            children: [
              Text(subtitle,
                style: TextStyle(fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: ConstColors.black
                ),),
              const Divider(
                thickness: 1.2,
                color: ConstColors.greenColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

}
dynamic openItemDialogue<T>({
  required BuildContext context,
  required TextEditingController handStockController,
  required TextEditingController expStockController,
  required TextEditingController dmgStockController,
  void Function(void Function())? dialogueState,
  // required void Function(String)? onHandStockChange,
  // required void Function(String)? onDmgChange,
  // required void Function(String)? onExpChange,
  String? Function(String?)? validateQuantity,
  required void Function()? onSubmit,
  required void Function()? onPop,

  required Widget Function(BuildContext, T) itemBuilder,
  required FutureOr<Iterable<T>> Function(String) suggestionsCallback,
  required void Function(Products?)? onSuggestionSelected,
  required TextEditingController productNameController,
}) {
  final size = MediaQuery.of(context).size;
  FocusNode focusNode = FocusNode();
  int offset = 0;

  return AlertDialog(
    backgroundColor: ConstColors.greenColor,
    title: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(0),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
        // child: SearchableDropDownField<T>(
        //   controller: productNameController,
        //   focusNode: focusNode,
        //   hintText: 'Select Product',
        //   itemBuilder: itemBuilder,
        //   suggestionsCallback: suggestionsCallback,
        //   onSuggestionSelected: onSuggestionSelected,
        // ),
        child: Card(
          color: ConstColors.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0)),
          child: DropdownButtonHideUnderline(
            child:
            SearchableDropdown<Products>.paginated(
              hintText: const Text('Select Products'),
              dropDownMaxHeight: 300, // Ensure dropdown height
              margin: const EdgeInsets.all(15),
              paginatedRequest: (index, String? searchKey) async {
                // Await the Future so we get the actual list
                final List<Products>? paginatedList = (await context.read<ProductController>().getAllProducts(
                  offset: index * 10, // Example pagination
                  query: searchKey?.trim().toLowerCase(),
                )).cast<Products>();

                // Ensure the list is not null, otherwise return an empty list
                if (paginatedList == null) return [];

                return paginatedList.map<SearchableDropdownMenuItem<Products>>((Products e) {
                  return SearchableDropdownMenuItem<Products>(
                    value: e,
                    label: e.itemDesc ?? 'No Description',
                    child: Text(e.itemDesc ?? 'No Description'),
                  );
                }).toList();
              },
              requestItemCount: 10, // Match this to your pagination size
              onChanged: onSuggestionSelected,
            ),

          ),
        ),
      ),
    ),
    content: Container(
      width: MediaQuery.of(context).size.width * 0.7,
      height: MediaQuery.of(context).size.height * 0.25,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: ConstColors.white,
        boxShadow: const [
          BoxShadow(

            offset: Offset(0, 1),
            blurRadius: 3,
            spreadRadius: 1,
            color: Colors.grey,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            SizedBox(
              height: 46,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Text(
                      'Stock In Hand',
                      style: TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: ConstColors.black
                      ),
                    ),
                  ),
                  SizedBox(
                    width: size.width * 0.28,
                    child: TextFormField(
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: ConstColors.black
                      ),
                      decoration: InputDecoration(

                        hintText: '+ Stock In Hand',
                        hintStyle:  TextStyle(fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: ConstColors.black
                        ),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: ConstColors.greyColor2),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: ConstColors.greyColor2),
                        ),
                      ),
                      controller: handStockController,
                      // onChanged: onHandStockChange,
                      validator: validateQuantity,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 46,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Text(
                      'Expire Stock',
                      style: TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: ConstColors.black
                      ),
                    ),
                  ),
                  SizedBox(
                    width: size.width * 0.28,
                    child: TextFormField(
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: ConstColors.black
                      ),
                      decoration: InputDecoration(

                        hintText: '+ Expire Stock',
                        hintStyle:  TextStyle(fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: ConstColors.black
                        ),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: ConstColors.greyColor2),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: ConstColors.greyColor2),
                        ),
                      ),
                      controller: expStockController,
                      // onChanged: onExpChange,
                      validator: validateQuantity,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 46,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Text(
                      'Damage Stock',
                      style: TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: ConstColors.black
                      ),
                    ),
                  ),
                  SizedBox(
                    width: size.width * 0.28,
                    child: TextFormField(
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: ConstColors.black
                      ),
                      decoration: InputDecoration(

                        hintText: '+ Damage Stock',
                        hintStyle:  TextStyle(fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: ConstColors.black
                        ),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: ConstColors.greyColor2),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: ConstColors.greyColor2),
                        ),
                      ),
                      controller: dmgStockController,
                      // onChanged: onDmgChange,
                      validator: validateQuantity,
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    ),
    actionsAlignment: MainAxisAlignment.spaceAround,
    actions: [
      TextButton(
        style: TextButton.styleFrom(
          backgroundColor: ConstColors.blueColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              4,
            ),
          ),
        ),
        onPressed: onPop,
        child: Text(
          'Cancel',
          style:
          TextStyle(fontSize: 11,
              fontWeight: FontWeight.w500,
              color: ConstColors.white
          ),
        ),
      ),

      TextButton(
        style: TextButton.styleFrom(
          backgroundColor: ConstColors.blueColor,
          side: const BorderSide(color: ConstColors.greenColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        onPressed: onSubmit,
        child: Text(
          'Ok',
          style:
          TextStyle(fontSize: 11,
              fontWeight: FontWeight.w500,
              color: ConstColors.white),
        ),
      ),
    ],
  );
}