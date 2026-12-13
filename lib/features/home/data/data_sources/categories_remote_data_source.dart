import '../model/category_model.dart';
import 'package:injectable/injectable.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


abstract class HomeRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
}

@LazySingleton(as: HomeRemoteDataSource)
class CategoriesRemoteDataSourceImpl implements HomeRemoteDataSource {
  final FirebaseFirestore firestore;

  CategoriesRemoteDataSourceImpl(this.firestore);

  @override
  Future<List<CategoryModel>> getCategories() async {
    final snapshot = await firestore.collection('categories').get();

    return snapshot.docs
        .map((doc) => CategoryModel.fromJson(
      doc.data(),
      doc.id,
    ))
        .toList();
  }
}