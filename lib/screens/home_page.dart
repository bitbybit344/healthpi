import 'package:flutter/material.dart';
import 'package:healthpi/theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: secondaryColor,
            size: 30,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        // crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                hintText: 'Search',
                suffixIcon: const Icon(
                  Icons.search,
                  color: secondaryColor,
                ),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide.none),
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Category_widget(
                icon: const Icon(Icons.fitness_center,
                    color: Colors.white, size: 40),
                label: 'Fitness',
              ),
              const Category_widget(
                icon: const Icon(Icons.fastfood_sharp,
                    color: Colors.white, size: 40),
                label: 'Diet',
              ),
              const Category_widget(
                icon: const Icon(Icons.qr_code_scanner_outlined,
                    color: Colors.white, size: 40),
                label: 'Scanner',
              )
            ],
          )
        ],
      ),
    );
  }
}

class Category_widget extends StatelessWidget {
  const Category_widget({
    Key? key,
    required this.icon,
    required this.label,
  }) : super(key: key);
  final Icon icon;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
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
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
