import 'package:flutter/material.dart';
import 'package:test/screens/sec_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              bottom: -15,
              left: -45,
              child: Image.asset("images/pizza.png", width: 250, height: 120),
            ),
            Positioned(
              bottom: -12,
              right: -36,
              child: Image.asset("images/burger.png", width: 116, height: 115),
            ),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: Color(0xff766F6F)),
                  color: Colors.white,
                ),
                width: 316,
                height: 450,
                padding: EdgeInsets.fromLTRB(35, 16, 35, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Log in",
                      style: GoogleFonts.rosario(
                        color: Color(0xffBE0127),
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 60),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Enter email or username",
                        fillColor: Color(0xffF5E9E9),
                        filled: true,
                        isDense: true,                        
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 12,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.black,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Password",
                        fillColor: Color(0xffF5E9E9),
                        filled: true,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 12,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.black,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      textAlign: TextAlign.right,
                      "Forgot Password?",
                      style: GoogleFonts.rosario(
                        color: Color(0xff766F6F),
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 25),
                    Center(
                      child: SizedBox(
                        width: 128,
                        height: 28,
                        child: MaterialButton(
                          shape: StadiumBorder(),
                          elevation: 10,
                          color: Color(0xffBE0127),
                          onPressed: () {},
                          child: Text(
                            "Log In",
                            style: GoogleFonts.rosario(
                              color: Color(0xffFFFFFF),
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 15),
                    Text(
                      textAlign: TextAlign.center,
                      "OR",
                      style: GoogleFonts.rosario(
                        color: Color(0xff766F6F),
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                    SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("images/google.png", height: 21, width: 21),

                        SizedBox(width: 15),
                        Image.asset(
                          "images/facebook.png",
                          height: 21,
                          width: 21,
                        ),
                      ],
                    ),
                    SizedBox(height: 55),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          "dont have an account? ",
                          style: GoogleFonts.rosario(
                            color: Color(0xff766F6F),
                            fontWeight: FontWeight.w400,
                            fontSize: 11,
                          ),
                        ),

                        TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const SecScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'sign up',
                            style: GoogleFonts.rosario(
                              color: Color.fromARGB(255, 24, 90, 232),
                              fontWeight: FontWeight.w400,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
