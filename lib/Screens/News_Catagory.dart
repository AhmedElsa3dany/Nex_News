import 'package:flutter/material.dart';
import 'package:pprews/Constants.dart';
import 'package:pprews/Screens/Home_View.dart';

import 'package:pprews/Widgets/listviewinfoBuilder.dart';

// ignore: camel_case_types
class News_Catagory extends StatelessWidget {
  const News_Catagory({
    super.key,
    required this.catagory,
  });
  final String catagory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackGroundColor,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            // begin: Alignment.topRight,
            end: Alignment.topRight,
            colors: [
              Color.fromARGB(255, 0, 174, 255),
              Color(0xffe64993),
            ],
          ),
        ),
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const Home_View(),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.arrow_left_rounded,
                        size: 100,
                        color: kButtColor,
                      ),
                    ),
                    Text(
                      catagory,
                      style: const TextStyle(
                        fontFamily: 'Lumanosimo',
                        fontWeight: FontWeight.w600,
                        fontSize: 30,
                        color: kPrimaryText,
                      ),
                    ),
                  ],
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(top: 15, left: 5),
                  child: Text(
                    " NEWS",
                    style: TextStyle(
                      fontFamily: 'Lumanosimo',
                      fontWeight: FontWeight.w600,
                      fontSize: 30,
                      color: kForeignText,
                    ),
                  ),
                ),
              ),
              listviewinfoBuilder(catagory: catagory),
            ],
          ),
        ),
      ),
    );
  }
}
