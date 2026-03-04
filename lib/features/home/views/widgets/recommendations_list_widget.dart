import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/features/home/models/top_headlines_api_response.dart';

class RecommendationsListWidget extends StatelessWidget {
  const RecommendationsListWidget({super.key, required this.articles});

  final List<Article> articles;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: articles.length,
      separatorBuilder: (context, index) => SizedBox(height: 16),
      itemBuilder: (context, index) {
        final article = articles[index];
        final publishedDate = DateFormat.yMMMd(
          'en_US',
        ).format(article.publishedAt ?? DateTime.now());
        return Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16.0),
              child: CachedNetworkImage(
                imageUrl:
                    article.urlToImage ??
                    'https://media.istockphoto.com/id/1243067197/photo/portrait-of-a-young-woman-who-is-using-the-futuristic-latest-innovation-technology-with.jpg?s=612x612&w=is&k=20&c=ET-3XYjATBHjsQOZ_izRE510FvHvV_dbmvku_rs4Yy4=',
                width: 120,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.source?.name ?? '',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    article.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    article.author != null && article.author!.isNotEmpty
                        ? (article.author!.length > 20
                              ? "${article.author!.substring(0, 20)}... . $publishedDate"
                              : "${article.author ?? ''} . $publishedDate")
                        : ' $publishedDate',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
