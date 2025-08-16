import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/model/news_response.dart';
import 'package:news_app/screens/detail_screen.dart';
import 'package:news_app/utils/helper.dart';

class NewsScreen extends StatefulWidget {
  final String category;
  const NewsScreen({super.key, this.category = "Technology"});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<List<Articles>?> _futureListArticles;
  @override
  void initState() {
    super.initState();
    _futureListArticles = getNews();
  }

  Future<List<Articles>?> getNews() async {
    var url = "https://newsapi.org/v2/";
    var endpoint = "top-headlines";
    var category = widget.category;
    var apiKey = "d5fcd4444a6e40518f7298afee8418bc";

    try {
      //  var uri = Uri.parse(
      //  url + endpoint + "?category=" + category + "&apiKey=" + apiKey,
      //  );

      var uri = Uri.parse("$url$endpoint?category=$category&apiKey=$apiKey");
      var response = await http.get(uri);
      var newsResponse = NewsResponse.fromJson(jsonDecode(response.body));

      if (response.statusCode == 200) {
        var status = newsResponse.status;
        var totalResults = newsResponse.totalResults;

        debugPrint("Status: $status, Total Results: $totalResults");
        return newsResponse.articles;
        // Handle the response data
      } else {
        var message = newsResponse.message;
        debugPrint("Error: $message");

        throw Exception(message);
      }
    } catch (exc) {
      debugPrint("Error: ${exc.toString()}");

      throw Exception(exc);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: _futureListArticles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            var errorMessage = snapshot.error.toString();
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(errorMessage),
                  ElevatedButton(
                    onPressed: () {
                      _futureListArticles = getNews();
                    },
                    child: Text("Refresh"),
                  ),
                ],
              ),
            );
          } else if (snapshot.hasData) {
            var listArticles = snapshot.data;
            if (listArticles == null || listArticles.isEmpty) {
              return Center(child: Text("Data Kosong"));
            } else {
              return ListView.builder(
                itemCount: listArticles.length,
                itemBuilder: (context, index) {
                  var article = listArticles[index];
                  return cardArticles(article);
                },
              );
            }
          }
          return SizedBox();
        },
      ),
    );
  }

  Widget cardArticles(Articles? article) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(article: article),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 128,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                  child: Image.network(
                    fit: BoxFit.cover,
                    article?.urlToImage ?? "https://placehold.co/100x100",
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.image_not_supported, size: 100);
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress != null) {
                        return Center(child: CircularProgressIndicator());
                      }
                      return child;
                    },
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(
                        article?.title ?? "No Title",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 16,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              article?.author ?? "No Author",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Text(
                            Helper.formattedDate(
                              article?.publishedAt ?? "",
                              "dd MMMM yyyy",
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
        ),
      ),
    );
  }
}
