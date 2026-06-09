
import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class DropDownWidget extends StatefulWidget {
  final List<String>? list;
  final String? selectedValue;
  final Future<void>? Function(String?)? onChanged;
  final String? Function(String?)? validate;
  final String? text;

  const DropDownWidget(
      {super.key,
      this.list,
      this.selectedValue,
      this.onChanged,
      this.text,
      this.validate});

  @override
  State<DropDownWidget> createState() => _DropDownWidgetState();
}

class _DropDownWidgetState extends State<DropDownWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black54, width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: DropdownButtonFormField<String>(
          decoration: const InputDecoration(
              enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent)),
              disabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent)),
              border: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent)),
              errorBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent)),
              focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent)),
              focusedErrorBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent))),
          value: widget.selectedValue,
          isExpanded: true,
          icon: Icon(
            Icons.arrow_drop_down_outlined,
            color: AppColors.darkBlue,
          ),
          elevation: 16,
          hint: Text(
            widget.text!,
            style:
                TextStyle(color: AppColors.darkBlue, fontWeight: FontWeight.w500),
          ),
          validator: widget.validate,
          style: TextStyle(
              color: AppColors.darkBlue, fontSize: 16, fontWeight: FontWeight.w500),
          onChanged: widget.onChanged!,
          items: widget.list!.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),

          autovalidateMode: AutovalidateMode.onUserInteraction,
        ),
      ),
    );
  }
}
