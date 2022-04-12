import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:healthpi/components/qr_code_scanner.dart';
import 'package:healthpi/screens/prescription.dart';
import 'package:healthpi/screens/profile_page.dart';
import 'package:healthpi/theme.dart';
import 'package:healthpi/widgets/category_tile.dart';
import 'package:healthpi/widgets/medication_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // botton Nav Bar ---------------------
  int _selectedIndex = 1;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  //-----------------------------
  @override
  void initState() {
    super.initState();
    _selectedIndex = 1;
  }

  List<Widget> _widgetOptions = <Widget>[
    PRESICRIPTION(),
    HOMEPAGE(),
    PROFILEPAGE(),
  ];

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
      // body: HOMEPAGE(searchController: searchController),
      body: _widgetOptions.elementAt(_selectedIndex),

      // botton Nav Bar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.ticket),
            label: 'Prescription',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: secondaryColor,
        onTap: _onItemTapped,
      ),
    );
  }
}

class HOMEPAGE extends StatelessWidget {
  HOMEPAGE({
    Key? key,
    // required this.searchController,
  }) : super(key: key);

  // final TextEditingController searchController;
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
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
              goto: HomePage(),
            ),
            const Category_widget(
              icon: const Icon(Icons.fastfood_sharp,
                  color: Colors.white, size: 40),
              label: 'Diet',
              goto: HomePage(),
            ),
            const Category_widget(
              icon: const Icon(Icons.qr_code_scanner_outlined,
                  color: Colors.white, size: 40),
              label: 'Scanner',
              goto: QRViewExample(),
            )
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              const Text(
                "Current Medication",
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                children: [
                  MedicationCard(
                    drugName: 'Paracetamol',
                    dosage: '2 Dos',
                    freq: '1-Morning, 1-Evening',
                  ),
                  MedicationCard(
                    drugName: 'Vicodin',
                    dosage: '2 Dos',
                    freq: '1-Morning, 1-Evening',
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
