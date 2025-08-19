import 'package:flutter/material.dart';
import 'package:pprews/Models/Catagory_cardModels.dart';
import 'package:pprews/Widgets/Catagory_Cards.dart';

class catagoryList extends StatelessWidget {
  const catagoryList({super.key});
  final List<Catagory_Models> catagories = const [
    Catagory_Models(
      image:
          "assests/black-eye-cyber-circuit-future-technology-concept-background-vector.jpg",
      text: "Technology",
    ),
    Catagory_Models(
      image:
          "assests/cHJpdmF0ZS9sci9pbWFnZXMvd2Vic2l0ZS8yMDIyLTA1L3BmLXMxMTMtMDQuanBn.webp",
      text: "Science",
    ),
    Catagory_Models(
      image:
          "assests/handsome-bearded-confident-businessman-wearing-600nw-1929287096.webp",
      text: "Business",
    ),
    Catagory_Models(
      image: "assests/speed-strength-young-male-athlete-260nw-2068189778.jpg",
      text: "Sport",
    ),
    Catagory_Models(
      image:
          "assests/white-color-d-music-notes-waves-isolated-black-background-western-fun-entertainment-commercial-celebration-joy-musician-115490616.webp",
      text: "Entertainment",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: catagories.length,
      itemBuilder: (context, index) {
        return Catagory_cards(catagory: catagories[index]);
      },
    );
  }
}
