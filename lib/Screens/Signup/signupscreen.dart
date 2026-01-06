import 'package:flutter/material.dart';
import 'package:instagram_app/Widgets/uihelper.dart';
import '../Bottomnav/bottomnavscreen.dart';
import '../Login/loginscreen.dart';

class Signupscreen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.CustomImage(imgurl: "instagramlogo.png"),
            SizedBox(height: 30),
            Uihelper.CustomTextField(
              controller: emailController,
              text: "Email",
              tohide: false,
              textInputType: TextInputType.emailAddress,
            ),
            SizedBox(height: 10),
            Uihelper.CustomTextField(
              controller: passwordController,
              text: "Password",
              tohide: true,
              textInputType: TextInputType.visiblePassword,
            ),
            SizedBox(height: 10),
            Uihelper.CustomTextField(
              controller: usernameController,
              text: "Username",
              tohide: false,
              textInputType: TextInputType.name,
            ),
            SizedBox(height: 30),
            Uihelper.CustomButton(
              callback: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Bottomnavscreen()),
                );
              },
              buttonname: "Sign Up",
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an Account?",
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),
                Uihelper.CustomTextButton(
                  callback: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Loginscreen()),
                    );
                  },
                  text: "Sign In",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
