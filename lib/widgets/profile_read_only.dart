import 'package:flutter/material.dart';

class ReadOnlyRowWidget extends StatelessWidget {
  final String? title;

  final String? value;

  const ReadOnlyRowWidget({super.key, this.title, this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Text(title!, style: TextStyle(color: Colors.white)),
          SizedBox(width: 5),
          Text(value!),
        ],
      ),
    );
  }
}
