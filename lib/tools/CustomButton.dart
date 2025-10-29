// ignore_for_file: must_be_immutable

import 'package:finance/constant/colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatefulWidget {
  CustomButton({super.key, required this.name, required this.color});
  String name;
  Color color;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 65,
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                widget.name,
                style: TextStyle(
                  color: kDark,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
