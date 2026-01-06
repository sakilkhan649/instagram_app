import 'package:flutter/material.dart';
import 'package:instagram_app/Screens/Signup/signupscreen.dart';
import 'package:instagram_app/Widgets/uihelper.dart';
import '../Bottomnav/bottomnavscreen.dart';

class Loginscreen extends StatelessWidget {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Uihelper.CustomImage(imgurl: "instagramlogo.png"),
            SizedBox(height: 20),
            Uihelper.CustomTextField(
              controller: emailController,
              text: "Email",
              tohide: false,
              textInputType: TextInputType.text,
            ),
            SizedBox(height: 15),
            Uihelper.CustomTextField(
              controller: passwordController,
              text: "Password",
              tohide: true,
              textInputType: TextInputType.text,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.only(right: 20),
                  child: Uihelper.CustomTextButton(
                    text: "Forgot password?",
                    callback: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Uihelper.CustomButton(
              callback: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Bottomnavscreen()),
                );
              },
              buttonname: "Log In",
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Uihelper.CustomImage(imgurl: "facebookicon.png"),
                Uihelper.CustomTextButton(
                  text: "Log in with Facebook",
                  callback: () {},
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "OR",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
                Uihelper.CustomTextButton(text: "Sign Up", callback: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Signupscreen()),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
