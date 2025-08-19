import 'package:flutter/material.dart';
import 'package:pprews/Models/getnews_modules.dart';
import 'package:pprews/Widgets/News_info.dart';

// ignore: must_be_immutable, camel_case_types
class NewsInfo_List extends StatelessWidget {
  List<News_Models> newsModels = [];

  NewsInfo_List({super.key, required this.newsModels});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(childCount: newsModels.length,
          (context, index) {
        return News_Info(
          newsModel: newsModels[index],
        );
      }),
    );
  }
}
