import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:healthpi/theme.dart';
import 'package:healthpi/widgets/user_details_tile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // botton Nav Bar ---------------------
  int _selectedIndex = 2;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  //-----------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: tertiaryColor,
            size: 30,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "MY PROFILE",
          style: TextStyle(
            color: tertiaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.more_vert,
              color: tertiaryColor,
              size: 30,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: PROFILEPAGE(),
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

class PROFILEPAGE extends StatelessWidget {
  const PROFILEPAGE({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Center(
          child: CircleAvatar(
            radius: 80,
            backgroundImage: NetworkImage(
                "https://image.shutterstock.com/image-vector/default-avatar-profile-icon-social-260nw-1677509740.jpg"),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(3.0),
          child: Text(
            "GOKUL S NATH",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(3.0),
          child: Text(
            "A678555@hpi",
            style: TextStyle(
              fontSize: 18,
              // fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Card(
            child: Column(
              children: [
                UserDetailsTile(
                  Item: 'Gender',
                  value: 'Male',
                ),
                UserDetailsTile(
                  Item: 'Email id',
                  value: 'gokullsnath@gmail.com',
                ),
                UserDetailsTile(
                  Item: 'Contact id',
                  value: '9953554616',
                ),
                UserDetailsTile(
                  Item: 'Blood Type',
                  value: 'A+',
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
