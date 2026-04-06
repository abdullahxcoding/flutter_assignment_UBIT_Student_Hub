import '../models/news_items.dart';

final List<NewsItem> mockNews = [
  NewsItem(
    id: '1',
    title: 'New Research Grant Awarded to Engineering Faculty',
    category: 'Academic',
    imageUrl:
        'https://media.licdn.com/dms/image/v2/C4E1BAQHRqCBfyzkjwQ/company-background_10000/company-background_10000/0/1584513285738/usdos_obo_cover?e=2147483647&v=beta&t=io-QIOvdg30LCq0BxA6vSjT6KkRdOZSvFsu0xChhDZ0',
    publishedDate: DateTime.now().subtract(Duration(hours: 2)),
    isFeatured: true,
  ),
  NewsItem(
    id: '2',
    title: 'Registration for fall...',
    category: 'Check your enrollment \n windows in the portal ',
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPeKepuwSxWLppFIZZXFOc6m4RTpj53EhwxQ&s',
    publishedDate: DateTime.now().subtract(Duration(days: 1)),
  ),
  NewsItem(
    id: '3',
    title: 'Annual Career fair ',
    category: 'prepare your digital portfolio \n for next tuesday',
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGhnu3l6_R4YLb8aTVKqDrvUvNSLw2avwvHw&s',
    publishedDate: DateTime.now().subtract(Duration(days: 2)),
  ),
  NewsItem(
    id: '4',
    title: 'Ai & Ethics workshop',
    category: 'Join the philosophy and tech \n departments this friday',
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRPBbBujS2p-d-g4tcbO8IoQEMsG7lUf-xDfQ&s',
    publishedDate: DateTime.now().subtract(Duration(days: 2)),
  ),
];
