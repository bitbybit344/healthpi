import 'package:flutter/material.dart';
import 'package:healthpi/theme.dart';
import 'package:healthpi/widgets/medication_card.dart';

class Category_widget extends StatelessWidget {
  const Category_widget({
    Key? key,
    required this.icon,
    required this.label,
    required this.goto,
  }) : super(key: key);
  final Icon icon;
  final String label;
  final Widget goto;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => goto,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.all(8),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: secondaryColor,
              ),
              child: icon,
            ),
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Text(
                label,
                style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
