import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce_app/forgot_password_page.dart';
import 'package:e_commerce_app/home_page.dart';
import 'package:e_commerce_app/sign_up_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/services/auth_services.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();
  final isPasswordHidden = true.obs;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Rxn<User> _firebaseUser = Rxn<User>();
  User? get user => _firebaseUser.value;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  @override
  void onInit() {
    super.onInit();

    _firebaseUser.bindStream(_auth.authStateChanges());
  }

  signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    final GoogleSignInAuthentication googleAuth =
        await googleUser!.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
      accessToken: googleAuth.accessToken,
    );

    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  // void Login() async {
  //   if (formkey.currentState!.validate()) {
  //     try {
  //       await _auth.signInWithEmailAndPassword(
  //         email: emailController.text.trim(),
  //         password: passwordController.text.trim(),
  //       );

  //       Get.snackbar("Login", "Logged in successfully",
  //           snackPosition: SnackPosition.BOTTOM);
  //       Get.off(() => HomePage());
  //     } on FirebaseAuthException catch (e) {
  //       print("FirebaseAuthException: ${e.code} - ${e.message}");
  //       Get.snackbar("Login Failed", e.message ?? "Authentication failed",
  //           snackPosition: SnackPosition.BOTTOM);
  //     } catch (e) {
  //       print("Unexpected error: $e");
  //       Get.snackbar("Error", "An unexpected error occurred",
  //           snackPosition: SnackPosition.BOTTOM);
  //     }
  //   }
  // }

  void login() async {
    if (!formkey.currentState!.validate()) return;

    try {
      // Call your updated API
      var response = await AuthService.loginUser(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      print("Login Response: $response"); // DEBUG: See the backend response

      if (response["success"] == true) {
        // Save token locally
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", response["token"]);

        Get.snackbar(
          "Login",
          "Logged in successfully",
          snackPosition: SnackPosition.BOTTOM,
        );

        // Navigate to Home
        Get.off(() => HomePage());
      } else {
        // Show backend error message
        Get.snackbar(
          "Login Failed",
          response["message"] ?? "Unknown error",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      // Catch any network or parsing errors
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void Logout() async {
    print("Loggout done");
    await GoogleSignIn().signOut();
    await _auth.signOut();
    Get.offAll(() => LoginPage());
  }

  void deleteAccount() async {
    try {
      final user = _auth.currentUser;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .delete();
      await user.delete();

      Get.snackbar("Account Deleted", "Your account has been removed");
      Get.offAll(() => LoginPage());
    } catch (e) {
      Get.snackbar("error", e.toString());
    }
  }
}

class LoginPage extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text(
                "Back!",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 20,
              ),
              Form(
                  key: controller.formkey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: controller.emailController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5)),
                          prefixIcon: Icon(
                            Icons.email,
                            color: Colors.grey,
                          ),
                          label: Text(
                            "Username or Email",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                              .hasMatch(value)) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Obx(
                        () => TextFormField(
                          controller: controller.passwordController,
                          obscureText: controller.isPasswordHidden.value,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5)),
                            label: Text(
                              "Password",
                              style: TextStyle(color: Colors.grey),
                            ),
                            prefixIcon: Icon(
                              Icons.lock,
                              color: Colors.grey,
                            ),
                            suffixIcon: IconButton(
                                onPressed: controller.togglePasswordVisibility,
                                icon: Icon(
                                  controller.isPasswordHidden.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                )),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter password';
                            } else if (value.length < 6) {
                              return 'Please enter valid password';
                            }
                            return null;
                          },
                        ),
                      ),
                      Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => Get.to(() => ForgotPasswordPage()),
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                  color: Color.fromARGB(255, 237, 47, 110)),
                            ),
                          )),
                      SizedBox(
                        height: 40,
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    Color.fromARGB(255, 237, 47, 110),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero)),
                            onPressed: controller.login,
                            child: Text(
                              "Login",
                              style: TextStyle(color: Colors.white),
                            )),
                      )
                    ],
                  )),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "-OR Continue with-",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () async {
                      try {
                        final result = await controller.signInWithGoogle();
                        if (result != null) {
                          Get.snackbar("Login", "Logged in with Google",
                              snackPosition: SnackPosition.BOTTOM);
                          Get.off(() => HomePage());
                        } else {
                          Get.snackbar("Error", "Google Sign-In was canceled",
                              snackPosition: SnackPosition.BOTTOM);
                        }
                      } catch (e) {
                        Get.snackbar("Error", "Google Sign-In failed: $e",
                            snackPosition: SnackPosition.BOTTOM);
                      }
                    },
                    icon: Image.asset(
                      'assets/imagecopy4.png',
                      height: 35,
                      width: 35,
                    ),
                  ),
                ],
              ),
              Center(
                child: GestureDetector(
                    onTap: () => Get.to(() => CreateAccountPage()),
                    child: RichText(
                      text: TextSpan(
                          text: "Create a Accont? ",
                          style: TextStyle(color: Colors.grey, fontSize: 15),
                          children: [
                            TextSpan(
                                text: "Sign Up",
                                style: TextStyle(
                                    color: Color.fromARGB(255, 237, 47, 110)))
                          ]),
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
