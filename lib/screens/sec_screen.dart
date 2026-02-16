import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/screens/first_screen.dart';
import 'package:test/screens/order_screen.dart';

class SecScreen extends StatelessWidget {
  const SecScreen({super.key});

static final GlobalKey<FormState> formstate = GlobalKey();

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
                padding: EdgeInsets.fromLTRB(35, 16, 35, 16),
                child: Form(
                  key:formstate ,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Sign Up",
                        style: GoogleFonts.rosario(
                          color: Color(0xffBE0127),
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 60),
                      TextFormField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "الحقل فارغ";                            
                          }
                          if (value.contains("@gmail.com")||value.contains("@hotmail.com")) {
                            return null ;
                          } else {
                            return("يجب ان يكون الايميل هوتمايل او  جيميل");
                          }
                        },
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
                      TextFormField(
                        validator: (value) {
                          if (value!.length < 8) {
                            return("لا يمكن ان تكون كلمة المرور اقل من 8 خانات");
                          }
                          if (value.isEmpty){
                            return("لا يمكن ان تكون الخانة فارغة") ;
                          }
                          if (!RegExp(r'[a-z]').hasMatch(value)){
                            return("يجب ان تحتوي كلمة المرور على حرف واحد صغير على الاقل");
                          }  
                          if (!RegExp(r'[A-Z]').hasMatch(value)){
                            return("يجب ان تحتوي كلمة المرور على حرف واحد كبير على الاقل");
                          } 
                          if (!RegExp(r'[0-9]').hasMatch(value)){
                            return("يجب ان تحتوي كلمة المرور على رقم واحد على الاقل");
                          } 
                          return null ;
                        },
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
                      SizedBox(height: 30),
                      TextFormField(
                        decoration: InputDecoration(
                          hintText: "Confirm Password",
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
                      Center(
                        child: SizedBox(
                          width: 128,
                          height: 28,
                          child: MaterialButton(
                            shape: StadiumBorder(),
                            elevation: 10,
                            color: Color(0xffBE0127),
                            onPressed: () {
                              if (formstate.currentState!.validate()){
                            Navigator.of(context).pushReplacement(
                           MaterialPageRoute(builder: (context) => const OrderScreen()));
                            
                          }else {
                            print("not valid");
                            } 
                            },
                            child: Text(
                              "Sign Up",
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
                      SizedBox(height: 32),
                  
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            textAlign: TextAlign.center,
                            "already have an account? ",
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
                                  builder: (context) => const FirstScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'log in',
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
            ),
          ],
        ),
      ),
    );
  }
}
