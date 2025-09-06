import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/news_model.dart';

class NewsApp extends StatefulWidget {
  const NewsApp({super.key});

  @override
  State<NewsApp> createState() => _NewsAppState();
}

class _NewsAppState extends State<NewsApp> {
  Future<NewsModel> getNews() async {
    final url =
        "https://newsapi.org/v2/everything?q=tesla&from=2025-08-06&sortBy=publishedAt&apiKey=1a1c2365dc9a4b20a4acdab82897c9ff";

    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      return NewsModel.fromJson(result);
    } else {
      return NewsModel();
    }
  }

  @override
  void initState() {
    super.initState();
    getNews();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.yellow[600],
        title: Text('News App'),
        centerTitle: true,
      ),

      body: FutureBuilder(
        future: getNews(),
        builder: (context, snapshot) {
          return ListView.builder(
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "${snapshot.data!.articles![index].urlToImage}",
                  ),
                ),
                title: Text("${snapshot.data!.articles![index].title}"),
                subtitle: Text(
                  "${snapshot.data!.articles![index].description}",
                ),
              );
            },
            itemCount: snapshot.data!.articles!.length,
          );
        },
      ),
    );
  }
}
