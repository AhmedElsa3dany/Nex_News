import 'package:flutter/material.dart';
import 'package:pprews/Constants.dart';

import 'package:pprews/Widgets/Catagory_cardList.dart';

import 'package:pprews/Widgets/listviewinfoBuilder.dart';

class Home_View extends StatelessWidget {
  const Home_View({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackGroundColor,

      //-----------------------------------------------------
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
          padding: const EdgeInsets.all(4.0),
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 30,
                ),
              ),
              const SliverToBoxAdapter(
                child: Card(
                  elevation: 5,
                  shadowColor: Color.fromARGB(255, 255, 0, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Nex",
                        style: TextStyle(
                          fontFamily: 'ProtestRevolution',
                          fontWeight: FontWeight.w600,
                          fontSize: 30,
                          color: kForeignColor,
                        ),
                      ),
                      Text(
                        "News",
                        style: TextStyle(
                          fontFamily: 'ProtestRevolution',
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          color: kBackGroundColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(top: 15, left: 5),
                  child: Text(
                    " CATAGORIES",
                    style: TextStyle(
                      fontFamily: 'Lumanosimo',
                      fontWeight: FontWeight.w600,
                      fontSize: 30,
                      color: kForeignText,
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 20,
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  height: 120,
                  child: const catagoryList(),
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(top: 15, left: 15),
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
              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 20,
                ),
              ),
              //--------------------------------------------------
              const listviewinfoBuilder(
                catagory: 'top',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
