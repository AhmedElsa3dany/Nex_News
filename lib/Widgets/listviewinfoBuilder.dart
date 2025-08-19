import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pprews/Models/getnews_modules.dart';
import 'package:pprews/Services/Getnews.dart';
import 'package:pprews/Widgets/newsinfo_list.dart';

class listviewinfoBuilder extends StatefulWidget {
  final String catagory;

  const listviewinfoBuilder({
    super.key,
    required this.catagory,
  });

  @override
  State<listviewinfoBuilder> createState() => _listviewinfoBuilderState();
}

class _listviewinfoBuilderState extends State<listviewinfoBuilder> {
  var future;
  @override
  void initState() {
    super.initState();
    future = Get_news(Dio()).getnews(catagory: widget.catagory);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<News_Models>>(
        future: future,
        builder: (context, Snapshot) {
          if (Snapshot.hasData) {
            return NewsInfo_List(
              newsModels: Snapshot.data!,
            );
          } else if (Snapshot.hasError) {
            return const SliverToBoxAdapter(
              child: Text("Opps There was an error,Please Try again"),
            );
          } else {
            return const SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator()),
            );
          }
        });
  }
}
