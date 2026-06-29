import 'package:flutter/material.dart';

class EmpData extends StatelessWidget {
  final String empID;
  final String empName;
  const EmpData({super.key, required this.empID, required this.empName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            flex: 2,
            child: Text(empID, style: Theme.of(context).textTheme.titleLarge)),
        Expanded(
            flex: 5,
            child:
                Text(empName, style: Theme.of(context).textTheme.titleMedium)),
      ],
    );
  }
}
