import 'package:flutter/material.dart';

class CustomDropdownButton extends StatelessWidget {
  List<String> values;
  double width;

  CustomDropdownButton({required this.values, required this.width, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      decoration: BoxDecoration(
        color: Color.fromRGBO(53, 53, 53, 1.0),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton(
        value: values.first,
        onChanged: (_) {},
        items: values
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        underline: Container(),
        dropdownColor: Color.fromRGBO(53, 52, 53, 1.0),
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
