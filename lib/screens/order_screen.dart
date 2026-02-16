import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/screens/account_screen.dart';
import 'package:test/screens/cart_screen.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int selectedCategory = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Image.asset(
                  "images/Ellipse.png",
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ],
            ),
            Positioned(
              top: 59,
              left: 18,
              child: Text(
                '''Choose the
FOOD you LOVE''',
                style: GoogleFonts.rowdies(
                  color: Color(0xffFFFFFF),
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Positioned(
              top: 137,
              left: 18,
              right: 18,
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  isDense: true,
                  fillColor: Color(0xffF8E0A0).withValues(alpha: 0.88),

                  hintText: "Search for a food item",
                  hintStyle: GoogleFonts.rowdies(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Color(0xffFFFFFF),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: Colors.white, width: 1),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 277,
              left: 18,
              child: Text(
                "Categories",
                style: GoogleFonts.rowdies(
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ),
            Positioned(
              top: 320,
              left: 0,
              right: 0,
              height: 100,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              setState(() {
                                selectedCategory = 0;
                              });
                            },
                            child: Container(
                              width: 110,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Color(0xffF3F3F3),
                                border: selectedCategory == 0
                                    ? Border.all(
                                        color: Colors.redAccent,
                                        width: 2,
                                      )
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    color: selectedCategory == 0
                                        ? Colors.redAccent
                                        : const Color.fromARGB(
                                            255,
                                            173,
                                            168,
                                            168,
                                          ),
                                    blurRadius: 5,
                                    spreadRadius: -1,
                                    offset: Offset(0, 6),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "images/Burger_icon.png",
                                width: 27.5,
                                height: 24.75,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Burgers",
                          style: GoogleFonts.rowdies(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 14),
                    Column(
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              setState(() {
                                selectedCategory = 1;
                              });
                            },
                            child: Container(
                              width: 110,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Color(0xffF3F3F3),
                                border: selectedCategory == 1
                                    ? Border.all(
                                        color: Colors.redAccent,
                                        width: 2,
                                      )
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    color: selectedCategory == 1
                                        ? Colors.redAccent
                                        : const Color.fromARGB(
                                            255,
                                            173,
                                            168,
                                            168,
                                          ),
                                    blurRadius: 5,
                                    spreadRadius: -1,
                                    offset: Offset(0, 6),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "images/pizza_icon.png",
                                width: 27.5,
                                height: 24.75,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Pizza",
                          style: GoogleFonts.rowdies(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 14),
                    Column(
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              setState(() {
                                selectedCategory = 2;
                              });
                            },
                            child: Container(
                              width: 110,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Color(0xffF3F3F3),
                                border: selectedCategory == 2
                                    ? Border.all(
                                        color: Colors.redAccent,
                                        width: 2,
                                      )
                                    : null,
                                boxShadow: [
                                  BoxShadow(
                                    color: selectedCategory == 2
                                        ? Colors.redAccent
                                        : const Color.fromARGB(
                                            255,
                                            173,
                                            168,
                                            168,
                                          ),
                                    blurRadius: 5,
                                    spreadRadius: -1,
                                    offset: Offset(0, 6),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "images/platter_icon.png",
                                width: 27.5,
                                height: 24.75,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Food",
                          style: GoogleFonts.rowdies(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 432,
              left: 18,
              child: Text(
                "Burgers",
                style: GoogleFonts.rowdies(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Positioned(
              top: 460,
              left: 0,
              right: 0,
              height: 220,
              child: ListView.builder(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 18),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [                    
                     Container(
                      width: 136,
                      padding:  EdgeInsets.all(7),
                      margin:  EdgeInsets.only(
                        right: 20,
                        bottom: 10,
                        top: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 120, 118, 118),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 15),
                          Image.asset(
                            "images/cheeseBurger.png",
                            height: 70,
                            width: 123,
                          ),
                          Text(
                            "Double Cheesy Burger",
                            style: GoogleFonts.rowdies(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 5),
                          Image.asset(
                            "images/stars.png",
                            height: 9.16,
                            width: 53.61,
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Rs.200",
                            style: GoogleFonts.rowdies(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (index == 0)
                    Positioned(
              top: -10,
              right: 3,
              child: Container(
                height: 32,
                width: 45,
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Color(0xffFF0000).withValues(alpha: 0.77),
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    '''high
                    order''',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.rowdies(
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                      height:0.6,
                    ),
                  ),
                ),
              ),
            ),
                    ],
                  );                  
                },
              ),
            ),            
            Positioned(
              top: 690,
              height: 70,
              width: 400,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(19, 0, 20, 9),
                color: Color(0xffD9D9D9),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const AccountScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'account',
                        style: GoogleFonts.rowdies(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    SizedBox(width: 60),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const OrderScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Order',
                        style: GoogleFonts.rowdies(
                          color: Color(0xff7E5050),
                          fontWeight: FontWeight.w500,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    SizedBox(width: 60),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const CartScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Cart',
                        style: GoogleFonts.rowdies(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 24,
                        ),
                      ),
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
