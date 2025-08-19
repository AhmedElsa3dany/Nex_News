import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:pprews/Constants.dart';
import 'package:pprews/Screens/Home_View.dart';
import 'package:typewritertext/typewritertext.dart';

class Intro extends StatelessWidget {
  const Intro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackGroundColor,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            end: Alignment.topRight,
            colors: [
              Color.fromARGB(255, 0, 174, 255),
              Color(0xffe64993),
            ],
          ),
        ),
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assests/Animation - 1722901317440.json',
                height: 300,
                animate: true,
                frameRate: FrameRate(1000),
              ),
              const SizedBox(
                height: 50,
              ),
              TypeWriter.text(
                //  repeat: true,
                'Discover A New Way To Stay Connected To The World With Our News App, Designed To Keep You Informed, Engaged, And Enlightened.',
                textAlign: TextAlign.justify,
                duration: const Duration(
                  milliseconds: 100,
                ),
                style: const TextStyle(
                  fontFamily: 'Lumanosimo',
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: kForeignText,
                  // wordSpacing: BorderSide.strokeAlignOutside,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 200),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      "Next",
                      style: const TextStyle(
                        fontFamily: 'KaushanScript',
                        fontWeight: FontWeight.bold,
                        fontSize: 35,
                        color: kPrimaryText,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const Home_View(),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.arrow_right,
                        size: 100,
                        color: kButtColor,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
