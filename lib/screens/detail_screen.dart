import 'package:flutter/material.dart';
import 'package:news_app/model/news_response.dart';
import 'package:news_app/screens/webview_screen.dart';
import 'package:news_app/utils/helper.dart';

class DetailScreen extends StatelessWidget {
  final Articles? article;
  const DetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var paddingTop = MediaQuery.of(context).padding.top;
    var formattedDate = Helper.formattedDate(
      article?.publishedAt ?? "",
      "dd MMMM yyyy",
    );
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: height / 3,
                  width: double.infinity,
                  color: Colors.blue,
                  child: Image.network(
                    fit: BoxFit.cover,
                    article?.urlToImage ?? "https://placehold.co/100x100",
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.image_not_supported_outlined);
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress != null) {
                        return Center(child: CircularProgressIndicator());
                      }
                      return child;
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: paddingTop, left: 16),
                  child: CircleAvatar(
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  child: Padding(
                    padding: EdgeInsets.only(top: paddingTop, right: 16),
                    child: CircleAvatar(
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  WebviewScreen(url: article?.url),
                            ),
                          );
                        },
                        icon: Icon(Icons.web),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article?.title ?? "Empty Title",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "${article?.author} - $formattedDate",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 16),
                  Text(
                    article?.description ?? "Empty description",
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    article?.description ?? "Empty description",
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    article?.description ?? "Empty description",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
