import 'package:flutter/material.dart';

class UserDetailsTile extends StatelessWidget {
  const UserDetailsTile({
    Key? key,
    required this.Item,
    required this.value,
  }) : super(key: key);
  final String Item;
  final String value;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        Item,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Padding(
        padding: EdgeInsets.all(8.0),
        child: Text(
          value,
          style: TextStyle(
            fontSize: 16,
            // fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
