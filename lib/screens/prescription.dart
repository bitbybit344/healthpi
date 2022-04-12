import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:healthpi/screens/cam.dart';
// import 'package:health/main.dart';
import 'package:healthpi/screens/sign_up_page.dart';
// import 'LoginPage.dart';

class prescription extends StatefulWidget {
  const prescription({Key? key}) : super(key: key);

  @override
  _prescriptionState createState() => _prescriptionState();
}

class _prescriptionState extends State<prescription> {
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: '#F4F4F4'.toColor(),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 30,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "PRESCRIPTION",
          style: TextStyle(
              fontSize: 25,
              color: '#30475E'.toColor(),
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins-Bold'),
        ),
        centerTitle: true,
      ),
      body: PRESICRIPTION(),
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
        selectedItemColor: Colors.orange,
        onTap: _onItemTapped,
      ),
    );
  }
}

class PRESICRIPTION extends StatelessWidget {
  const PRESICRIPTION({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: '#F4F4F4'.toColor(),
      child: Column(
        //crossAxisAlignment: CrossAxisAlignment.center,
        //mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          SizedBox(
            height: 40,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Container(
              padding: EdgeInsets.fromLTRB(17, 7, 17, 7),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(200)),
              child: TextField(
                decoration: InputDecoration(
                    hintText: "Medicine Name",
                    hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                        fontFamily: 'Poppins-Regular'),
                    border: InputBorder.none),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Container(
              padding: EdgeInsets.fromLTRB(17, 7, 17, 7),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(200)),
              child: TextField(
                decoration: InputDecoration(
                    hintText: "Dosage",
                    hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                        fontFamily: 'Poppins-Regular'),
                    border: InputBorder.none),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Container(
              padding: EdgeInsets.fromLTRB(17, 7, 17, 150),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(45)),
              child: TextField(
                decoration: InputDecoration(
                    hintText: "Description",
                    hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                        fontFamily: 'Poppins-Regular'),
                    border: InputBorder.none),
              ),
            ),
          ),
          SizedBox(height: 40),
          TextButton(
            child: Text("Add Prescription",
                style: TextStyle(fontSize: 20, fontFamily: 'Poppins-Regular')),
            style: ButtonStyle(
                padding: MaterialStateProperty.all<EdgeInsets>(
                    EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
                backgroundColor:
                    MaterialStateProperty.all<Color>('#203F6E'.toColor()),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ))),
            onPressed: () => null,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextButton(
              child: Text("Scan Prescription",
                  style:
                      TextStyle(fontSize: 20, fontFamily: 'Poppins-Regular')),
              style: ButtonStyle(
                  padding: MaterialStateProperty.all<EdgeInsets>(
                      EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                  foregroundColor:
                      MaterialStateProperty.all<Color>(Colors.white),
                  backgroundColor:
                      MaterialStateProperty.all<Color>('#203F6E'.toColor()),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ))),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CameraExampleHome(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
