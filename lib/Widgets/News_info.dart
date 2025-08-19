import 'package:flutter/material.dart';
import 'package:pprews/Constants.dart';
import 'package:pprews/Models/getnews_modules.dart';
import 'package:pprews/Widgets/Webview.dart';

class News_Info extends StatelessWidget {
  const News_Info({
    super.key, // Added null safety
    required this.newsModel,
  }); // Pass key to super constructor

  final News_Models newsModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WebViewApp(url: newsModel.link),
                ),
              );
            },
            child: Card(
              elevation: 2,
              shadowColor: const Color.fromARGB(255, 245, 5, 5),
              color: kPrimary2Text,
              child: Column(
                children: [
                  Container(
                    height: 300,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: NetworkImage(
                          newsModel.new_image ??
                              "https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcS1PL9zY6gOgPmGHEnaP0aXHfx3jniBUVQBYIs6LzwRPVyG",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        newsModel.new_title ?? " ",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 25,
                          color: kForeignText,
                        ),
                      ),
                      Text(
                        newsModel.desc ?? " ",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 20,
                          color: Color.fromARGB(255, 15, 6, 6),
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
    );
  }
}




        /* Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 5,
                    color: const Color.fromARGB(255, 246, 18, 1),
                  ),
                ),
                Expanded(
                  child: Container(
                      height: 5, color: Color.fromARGB(255, 239, 248, 3)),
                ),
                Expanded(
                  child: Container(
                    height: 5,
                    color: Color(0xfffcfefe),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 5,
                    color: Color.fromARGB(255, 18, 19, 1),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 5,
                    color: Color.fromARGB(255, 3, 247, 15),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 5,
                    color: Color.fromARGB(255, 242, 5, 246),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );*/
  


