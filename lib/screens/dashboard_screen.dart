import 'package:flutter/material.dart';
import '../utilities/constant.dart';
import '../widgets/status_card.dart';
import '../widgets/featured_news_card.dart';
import '../widgets/news_cards.dart';
import '../../data/mock_news.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback? onMenuPressed;

  const DashboardScreen({Key? key, this.onMenuPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: onMenuPressed,
        ),
        title: const Text(
          'UBIT Hub',
          style: TextStyle(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.bold,
              fontSize: 24),
        ),
        actions: [
          CircleAvatar(
            backgroundColor: AppColors.primaryBlue,
            child: Text(
              'MA',
              style: TextStyle(color: Colors.white),
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primaryBlue,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back, Muhammad Abdullah!',
              style: AppTextStyles.heading,
            ),
            const SizedBox(height: 8),
            const Text(
              'Your academic architect dashboard is ready ',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 24),
            const Row(
              children: [
                Expanded(
                  child: StatusCard(
                    title: 'CURRENT GPA',
                    value: '3.57',
                    color: Colors.white,
                    text_color: AppColors.primaryBlue,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: StatusCard(
                    title: 'Next Class',
                    value: 'SE 455',
                    color: AppColors.primaryBlue,
                    text_color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Campus News',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('See All',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FeaturedNewsCard(
              newsItem: mockNews.firstWhere((item) => item.isFeatured),
            ),
            const SizedBox(height: 16),
            ...mockNews
                .where((item) => !item.isFeatured)
                .map((newsItem) => NewsCard(newsItem: newsItem))
                .toList(),
          ],
        ),
      ),
    );
  }
}
