import 'dart:async';
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:retail_audit_app/stock/widget/styles.dart';
import 'colors.dart';
import 'package:intl/intl.dart';
// import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class ReusableDropdownFieldsign extends StatelessWidget {
  const ReusableDropdownFieldsign({
    super.key,
    required this.items,
    this.hint,
    required this.controller,
    this.bgColor,
    this.hintTextColor,
    this.textColor,
    this.subtitle,
    this.subtitleColor,
    this.onChanged,
    this.isEnabled = true,
    this.initialValue,
    this.validator,
  });
  final List<DropDownValueModel> items;
  final String? hint;
  final TextEditingController controller;
  final Color? bgColor;
  final Color? hintTextColor;
  final Color? textColor;
  final String? subtitle;
  final Color? subtitleColor;
  final ValueChanged<String?>? onChanged;
  final bool isEnabled;
  final String? initialValue;
  final FormFieldValidator<String?>? validator;
  @override
  Widget build(BuildContext context) {
    if (initialValue != null && initialValue!.isNotEmpty) {
      controller.text = initialValue!;
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 18, right: 18, top: 4, bottom: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 1,),
                child: Text(
                  subtitle!,
                  style: MyTextStyles.mediumText.copyWith(
                    fontFamily: "AssistantMEDIUM",
                    color: subtitleColor ?? ConstColors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: bgColor ?? ConstColors.white,
              ),
              height: 45,
              padding:
              const EdgeInsets.only(left: 8, right: 10, bottom: 8, top: 6),
              child: ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(
                  scrollbars: true,
                ),
                child: DropDownTextField(
                  clearOption: false,
                  enableSearch: true,
                  textFieldFocusNode: FocusNode(),
                  searchFocusNode: FocusNode(),
                  listSpace: 2,
                  listPadding: ListPadding(top: 7,),
                  listTextStyle: MyTextStyles.mediumText.copyWith(
                    fontSize: 11,
                    height: 1,
                    fontFamily: "AssistantMEDIUM",
                    color: hintTextColor ?? ConstColors.black,
                  ),
                  dropDownItemCount: 6,
                  searchShowCursor: true,
                  textFieldDecoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: hint ?? 'Select Company',
                    hintStyle: MyTextStyles.mediumText.copyWith(
                      fontFamily: "AssistantMEDIUM",
                      fontSize: 12,
                      color: hintTextColor ?? ConstColors.black,
                    ),
                  ),
                  dropDownList: items
                      .map(
                        (item) => DropDownValueModel(
                      name: item.name,
                      value: item.value,
                    ),
                  )
                      .toList(),
                  textStyle: MyTextStyles.mediumText1.copyWith(
                    fontFamily: "AssistantMEDIUM",
                    fontSize: 12,
                    color: textColor ?? ConstColors.black,

                  ),

                  onChanged: (val) {
                    controller.text = val?.value ?? '';
                    if (onChanged != null) {
                      onChanged!(val?.value);
                    }
                  },
                  validator: validator,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReusableTextwidgetField extends StatefulWidget {
  const ReusableTextwidgetField({
    super.key,
    this.subtitle,
    required this.controller,
    this.validator,
    this.bgColor,
    this.subtitleColor,
    this.textColor,
    this.hintTextColor,
    this.keyboardType,
    this.isEnabled,
    this.onChanged,
    this.readonly,
    this.isPasswordField = false,
    this.isDateField = false,
    this.maxLines = 1,
    this.minLength,
    this.maxLength, this.onDatePicked,
  });

  final bool? readonly;
  final String? subtitle;
  final Color? bgColor;
  final Color? subtitleColor;
  final Color? textColor;
  final Color? hintTextColor;
  final TextInputType? keyboardType;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool? isEnabled;
  final void Function(String)? onChanged;
  final bool isPasswordField;
  final bool isDateField;
  final int maxLines;
  final int? minLength;
  final int? maxLength;
  final void Function(DateTime)? onDatePicked;

  @override
  State<ReusableTextwidgetField> createState() => _ReusableTextwidgetFieldState();
}
class _ReusableTextwidgetFieldState extends State<ReusableTextwidgetField> {
  bool _obscureText = true;
  String? _errorText;
  int _currentMaxLines = 1;
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_adjustMaxLines);

    // ✅ Auto-fill current date if it's a date field and controller is empty
    if (widget.isDateField && widget.controller.text.isEmpty) {
      final today = DateTime.now();
      widget.controller.text = DateFormat('dd-MMM-yy').format(today);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_adjustMaxLines);
    super.dispose();
  }
  void _validateInput(String value) {
    setState(() {
      if (widget.minLength != null && value.length < widget.minLength!) {
        _errorText = 'Must be at least ${widget.minLength} characters long.';
      } else if (widget.maxLength != null && value.length > widget.maxLength!) {
        _errorText = 'Cannot exceed ${widget.maxLength} characters.';
      } else {
        _errorText = null;
      }
    });
  }

  void _adjustMaxLines() {
    int newMaxLines = widget.controller.text.length > 50
        ? 3
        : widget.controller.text.length > 25
        ? 2
        : 1;

    if (newMaxLines != _currentMaxLines) {
      setState(() {
        _currentMaxLines = newMaxLines;
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime selectedDate = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate) {
      String formattedDate = DateFormat('dd-MMM-yy').format(picked);
      widget.controller.text = formattedDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 18, right: 18, top: 4, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: widget.bgColor ?? Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8,),
              child: TextFormField(
                controller: widget.controller,
                onTap: widget.isDateField
                    ? () => _selectDate(context)
                    : null,
                readOnly: widget.isDateField || (widget.readonly ?? false),
                onChanged: (value) {
                  if (!(widget.readonly ?? false) && !widget.isDateField) {
                    _validateInput(value);
                    widget.onChanged?.call(value);
                  }
                },
                keyboardType: widget.keyboardType,
                obscureText: widget.isPasswordField ? _obscureText : false,
                maxLines: _currentMaxLines,
                minLines: 1,
                maxLength: widget.maxLength,
                style:  MyTextStyles.mediumText.copyWith(
                  fontFamily: "AssistantMEDIUM",
                  color:  ConstColors.black,
                ),

                decoration: InputDecoration(
                  hintText: widget.subtitle,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 13),
                  hintStyle:   MyTextStyles.mediumText.copyWith(
                    fontFamily: "AssistantMEDIUM",
                    color: Colors.black
                  ),
                  border: InputBorder.none,
                  suffixIcon: widget.isDateField
                      ? Icon(Icons.calendar_month, size: 16, color: Colors.black)
                      : null,
                ),
              ),
            ),
          ),
          if (_errorText != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                _errorText!,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}