import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  Future<void> googleSignin() async {
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;

    try {
      var result = await googleSignIn.authenticate();
      if (kDebugMode) {
        print(result);
      }
    } catch (error) {
      if (kDebugMode) {
        print('Error: $error');
      }
    }
  }

  Future<void> facebookSignin() async {
    if (kDebugMode) {
      print("FaceBook");
    }
    try {
      final result =
          await FacebookAuth.i.login(permissions: ['public_profile', 'email']);
      if (result.status == LoginStatus.success) {
        final userData = await FacebookAuth.i.getUserData();
        if (kDebugMode) {
          print(userData);
        }
      }
    } catch (error) {
      if (kDebugMode) {
        print(error);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SignIn',
          style: TextStyle(
            color: Colors.black,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightGreen,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: googleSignin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                ),
                icon: Image.asset(
                  'assets/images/google_icon.png',
                  height: 15,
                  width: 15,
                ),
                label: const Text(
                  'Google SignIn',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              ElevatedButton.icon(
                onPressed: facebookSignin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                ),
                icon: Image.asset(
                  'assets/images/meta_icon.png',
                  height: 15,
                  width: 15,
                ),
                label: const Text(
                  'Meta SignIn',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
