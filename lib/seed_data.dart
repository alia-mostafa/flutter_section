import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> seedCategories() async {
  final firestore = FirebaseFirestore.instance;

  final categories = [
    {'name': 'Birthday', 'icon': '🎂', 'itemsCount': 49},
    {'name': 'Graduation', 'icon': '🎓', 'itemsCount': 73},
    {'name': 'Wedding', 'icon': '💍', 'itemsCount': 43},
    {'name': 'Anniversary', 'icon': '🥂', 'itemsCount': 49},
    {'name': 'Valentine\'s', 'icon': '❤️', 'itemsCount': 28},
    {'name': 'Mother\'s Day', 'icon': '🌸', 'itemsCount': 50},
  ];

  final batch = firestore.batch();
  for (final category in categories) {
    final doc = firestore.collection('categories').doc();
    batch.set(doc, category);
  }
  await batch.commit();
}

Future<void> seedGifts() async {
  final db = FirebaseFirestore.instance;

  final gifts = [
    {'name': 'Succulent Garden Kit', 'category': 'Birthday', 'price': 68, 'oldPrice': 0, 'discount': 0, 'rating': 4.7, 'reviews': 120},
    {'name': 'Teddy Bear', 'category': 'Birthday', 'price': 25, 'oldPrice': 35, 'discount': 29, 'rating': 4.4, 'reviews': 95},
    {'name': 'Leather Wallet', 'category': 'Graduation', 'price': 90, 'oldPrice': 110, 'discount': 18, 'rating': 4.8, 'reviews': 200},
    {'name': 'Flower Bouquet', 'category': 'Wedding', 'price': 55, 'oldPrice': 0, 'discount': 0, 'rating': 4.6, 'reviews': 150},
    {'name': 'Scented Candle Set', 'category': 'Anniversary', 'price': 45, 'oldPrice': 60, 'discount': 25, 'rating': 4.5, 'reviews': 85},
    {'name': 'Photo Frame', 'category': 'Valentine\'s', 'price': 30, 'oldPrice': 0, 'discount': 0, 'rating': 4.3, 'reviews': 60},
    {'name': 'Perfume Gift Box', 'category': 'Mother\'s Day', 'price': 80, 'oldPrice': 100, 'discount': 20, 'rating': 4.9, 'reviews': 310},
  ];

  final batch = db.batch();
  for (var i = 0; i < gifts.length; i++) {
    final doc = db.collection('gifts').doc();
    batch.set(doc, {
      ...gifts[i],
      'imageUrl': 'https://picsum.photos/400/400?random=${i + 1}',
    });
  }
  await batch.commit();
}