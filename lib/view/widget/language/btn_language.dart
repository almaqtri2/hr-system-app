import 'package:flutter/material.dart';
import '../../../core/constant/color.dart';

class BtnLanguage extends StatelessWidget {
  final String btnText;
  final void Function()? onPressed;
  const BtnLanguage({super.key, required this.btnText, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity,
        height: 50,
        child: MaterialButton(
          color: AppColor.primaryColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0)),
          textColor: Colors.white,
          onPressed: onPressed,
          child: Text(
            btnText,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ));
  }
}
