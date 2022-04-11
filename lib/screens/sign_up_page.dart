import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color : '#FF825A'.toColor(),
        ),
        child: Column(
          children: <Widget>[
            SizedBox(height: 80,),
            Header(),
            SizedBox(height: 30,),
            Expanded(child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60),
                    topRight: Radius.circular(60),
                  )
              ),
              child: InputWrapper(),
            ))
          ],
        ),
      ),
    );
  }
}

class Header extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Text("HealthPi", style: TextStyle(color: Colors.white, fontSize: 30, fontFamily: 'Poppins',fontWeight: FontWeight.w700),),
          ),
          SizedBox(height: 10,),
        ],
      ),
    );
  }
}

class InputWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Container(
        color: '#F5F5F5'.toColor(),
        child: Column(
          children: <Widget>[
            SizedBox(height: 70,),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20)
              ),
              child: InputField("Username"),
            ),
            SizedBox(height: 40,),
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20)
              ),
              child: InputField("Password"),
            ),
            SizedBox(height: 40,),
            Text(
              "Forgot Password ?",
              style: TextStyle(color: Colors.lightBlue),
            ),
            SizedBox(height: 40,),
            Button(),
            SizedBox(height: 40,),
            Text(
              "Don't have an account ? Sign Up",
              style: TextStyle(color: Colors.lightBlue),
            ),
          ],
        ),
      ),
    );
  }
}

class Button extends StatelessWidget{
  @override
  Widget build(BuildContext context) {

    return Container(
      height: 50,
      margin: EdgeInsets.symmetric(horizontal: 50),
      decoration: BoxDecoration(
        color: Colors.cyan,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text("Sign In",style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold
        ),),
      ),
    );
  }
}

class InputField extends StatelessWidget{
  InputField(String s){
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          padding: EdgeInsets.all(10),
          /*decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: Colors.grey),
                  right: BorderSide(color: Colors.grey),
                  left: BorderSide(color: Colors.grey),
                  top: BorderSide(color: Colors.grey)
              )
          ),*/
          child: TextField(
            decoration: InputDecoration(
                hintText: "Username",
                hintStyle: TextStyle(color: Colors.grey,fontSize: 20),
                border: InputBorder.none
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.all(10),
          /*decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: Colors.grey),
                  right: BorderSide(color: Colors.grey),
                  left: BorderSide(color: Colors.grey),
                  top: BorderSide(color: Colors.grey)
              )
          ),*/
          child: TextField(
            decoration: InputDecoration(
                hintText: "Password",
                hintStyle: TextStyle(color: Colors.grey, fontSize: 20),
                border: InputBorder.none
            ),
          ),
        ),
      ],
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
