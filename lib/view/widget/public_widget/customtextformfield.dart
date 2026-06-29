import 'package:flutter/material.dart';

import '../../../core/constant/color.dart';

class CustomTextFormField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final IconData? icon;
  final TextEditingController textController;
  final String? Function(String?)? valid;
  final bool? obscureText;
  final bool? readOnly;
  final TextDirection? textDirection;
  final void Function()? onTapIcon;
  final void Function(String)? onFieldSubmitted;
  final int? maxLines;
  final int? minLines;
  const CustomTextFormField({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.icon,
    required this.textController,
    this.valid,
    this.obscureText,
    this.readOnly,
    this.onTapIcon,
    this.maxLines,
    this.minLines,
    this.onFieldSubmitted,
    this.textDirection,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        textDirection:
            textDirection != null && textDirection == TextDirection.ltr
                ? TextDirection.ltr
                : null,
        readOnly: readOnly == null || readOnly == false ? false : true,
        validator: valid,
        controller: textController,
        maxLines: maxLines ?? 1,
        minLines: minLines ?? 1,
        obscureText: obscureText == null || obscureText == false ? false : true,
        decoration: InputDecoration(
          // iconColor: AppColor.black,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle: Theme.of(context).textTheme.labelLarge,
          label: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(labelText),
          ),
          suffixIconColor: AppColor.gray,
          suffixIcon: InkWell(
            onTap: onTapIcon,
            child: Icon(
              icon,
            ),
          ),
          hintText: hintText,
          hintStyle: Theme.of(context).textTheme.labelSmall,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 1.0),
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        style: const TextStyle(color: AppColor.black),
        cursorColor: AppColor.primaryColor,
        onFieldSubmitted: onFieldSubmitted,
      ),
    );
  }
}
