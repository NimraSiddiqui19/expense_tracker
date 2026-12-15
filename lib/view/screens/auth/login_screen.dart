import 'package:expense_tracker/services/firebaseservices.dart';
import 'package:expense_tracker/utils/app_assets.dart';
import 'package:expense_tracker/utils/app_colors.dart';
import 'package:expense_tracker/view/components/custom_button.dart';
import 'package:expense_tracker/view/components/custom_text_field.dart';
import 'package:expense_tracker/view/screens/auth/signup_screen.dart';
import 'package:expense_tracker/view/screens/main_screen/bottom_nav_home_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  
   

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController =  TextEditingController();
  TextEditingController PasswordController =  TextEditingController();


  bool isPasswordHidden = true;

  void onEyeTapped() {
    // if (isPasswordHidden) {
    //   isPasswordHidden = false;
    // } else {
    //   isPasswordHidden = true;
    // }
    isPasswordHidden = !isPasswordHidden;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 20,
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.greenColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Image.asset(AppAssets.walletIcon, scale: 2),
                    // Icon(Icons.wallet,color: Colors.white,),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Text(
                        "Welcome back",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
                        ),
                      ),
                      Text(
                        "Log in to see your expenses on any device.",
                        style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 25,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Text(
                        "Email",
                        style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      CustomTextField(
                        hintText: "you@yopmail.com",
                        textFieldController: emailController

                        
                      ),
                      Text('Hint: nimra123@gmail.com')

                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Text(
                        "Password",
                        style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          
                        ),
                      ),
                      CustomTextField(
                        hintText: "Enter your password",
                        textFieldController: PasswordController,
                        suffixIcon: isPasswordHidden
                            ? Icons.visibility_off
                            : Icons.remove_red_eye,
                        onSuffixTap: () {
                          onEyeTapped();
                        },
                        isObscure: isPasswordHidden,
                        
                      ),
                      Text('Hint: nimra123'),

                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "Forgot password?",
                          style: TextStyle(
                            color: AppColors.greenColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  /*CustomButton(
                    buttonColor: AppColors.greenColor,
                    buttonText: "Login",
                    textColor: AppColors.pureWhite,
                    onButtonTap: (){
                      
                      //sir ka code 
                      
                      FireAuthServices().signinWithEmailAndPassword(
                  
                      EmailAdress: 'EmailAdress',
                       passwrod: 'passwrod',
                                         );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BottomNavHomeScreen(),
                        ),
                      );
                    },
                  ),*/

                  
CustomButton(
  buttonColor: AppColors.greenColor,
  buttonText: "Login",
  textColor: AppColors.pureWhite,
  onButtonTap: () async {
    String email = emailController.text.trim();
    String password = PasswordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter email and password'),
        ),
      );
      return;
    }

    try {
      await FireAuthServices().signinWithEmailAndPassword(
        EmailAdress: email,
        passwrod: password,
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BottomNavHomeScreen(),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login failed: $e'),
        ),
      );
    }
  },
),



                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: AppColors.whiteColor,
                          // indent: 2,
                        ),
                      ),
                      Text("or"),
                      Expanded(child: Divider(color: AppColors.whiteColor)),
                    ],
                  ),
                  CustomButton(
  buttonColor: AppColors.pureWhite,
  buttonText: "Continue with Google",
  textColor: AppColors.pureBlack,
  onButtonTap: () async {
    try {
      await FireAuthServices().signInWithGoogle();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BottomNavHomeScreen(),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Google login failed: $e'),
        ),
      );
    }
  },
),
                ],
              ),
              SizedBox(height: 50),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'New to Kharcha? ',
                    style: TextStyle(color: AppColors.greyColor, fontSize: 18),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupScreen(),
                              ),
                            );
                          },
                        text: 'Create account',
                        style: TextStyle(
                          color: AppColors.greenColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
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
