import 'package:flutter/material.dart';
import 'package:pprews/Constants.dart';
import 'package:pprews/Models/Catagory_cardModels.dart';
import 'package:pprews/Screens/News_Catagory.dart';

class Catagory_cards extends StatelessWidget {
  const Catagory_cards({
    super.key,
    required this.catagory,
  });

  final Catagory_Models catagory;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) {
              return News_Catagory(
                catagory: catagory.text,
              );
            },
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: Container(
          width: 230,
          decoration: BoxDecoration(
            border: Border.all(
              color: kForeignText,
              width: 1,
            ),
            color: const Color.fromARGB(255, 219, 216, 206),
            image: DecorationImage(
                image: AssetImage(catagory.image), fit: BoxFit.fill),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            shape: BoxShape.rectangle,
          ),
          child: Center(
            child: Text(
              catagory.text,
              style: const TextStyle(
                fontFamily: 'KaushanScript',
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
