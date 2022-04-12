import 'package:flutter/material.dart';
import 'package:healthpi/screens/home_page.dart';
import 'prescription.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: '#FF825A'.toColor(),
        ),
        child: Column(
          children: <Widget>[
            SizedBox(
              height: 80,
            ),
            Header(),
            SizedBox(
              height: 30,
            ),
            Expanded(
                child: Container(
              decoration: BoxDecoration(
                  color: '#F5F5F5'.toColor(),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60),
                    topRight: Radius.circular(60),
                  )),
              child: InputWrapper(),
            ))
          ],
        ),
      ),
    );
  }
}

class Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Text(
              "HealthPi",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontFamily: 'Poppins-Bold',
                  fontWeight: FontWeight.w700),
            ),
          ),
          SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}

class InputWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        //color: '#F5F5F5'.toColor(),
        child: Column(
          children: <Widget>[
            SizedBox(
              height: 70,
            ),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(200)),
              child: InputField("Username"),
            ),
            SizedBox(
              height: 13,
            ),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(200)),
              child: InputField("Password"),
            ),
            SizedBox(
              height: 31,
            ),
            TextButton(
              child: Text("Sign In",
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
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return HomePage();
                }));
              },
            ),
            SizedBox(
              height: 55,
            ),
            Text(
              "Forgot Password?",
              style: TextStyle(
                color: '#203F6F'.toColor(),
                fontSize: 19.2,
              ),
            ),
            SizedBox(
              height: 7.5,
            ),
            const Divider(
              //height: 20,
              thickness: 0.5,
              indent: 50,
              endIndent: 50,
              color: Colors.grey,
            ),
            SizedBox(
              height: 7.5,
            ),
            Text(
              "Create New Account",
              style: TextStyle(
                color: '#203F6F'.toColor(),
                fontSize: 19.2,
              ),
            ),
            SizedBox(
              height: 55,
            ),
            TextButton(
              child: Text("Sign up",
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
              onPressed: () => null,
            ),
          ],
        ),
      ),
    );
  }
}

//Button
/*class Button extends StatelessWidget{
  String s = "";
  Button(String str){
    s = str;
  }
  @override
  Widget build(BuildContext context) {

    return TextButton(
        child: Text(s, style: TextStyle(
            fontSize: 20,
            fontFamily: 'Poppins-Regular')
        ),
        style: ButtonStyle(
            padding: MaterialStateProperty.all<EdgeInsets>(EdgeInsets.symmetric(horizontal: 40,vertical: 15)),
            foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
            backgroundColor: MaterialStateProperty.all<Color>('#203F6E'.toColor()),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                )
            )
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context){
            return prescription();
          }));
        },
    );
  }
}*/

class InputField extends StatelessWidget {
  String s = "";
  InputField(String str) {
    s = str;
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(17, 10, 17, 10),
      child: TextField(
        decoration: InputDecoration(
            hintText: s,
            hintStyle: TextStyle(
                color: Colors.grey,
                fontSize: 20,
                fontFamily: 'Poppins-Regular'),
            border: InputBorder.none),
      ),
    );
  }
}

extension ColorExtension on String {
  toColor() {
    var hexColor = this.replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF" + hexColor;
    }
    if (hexColor.length == 8) {
      return Color(int.parse("0x$hexColor"));
    }
  }
}
