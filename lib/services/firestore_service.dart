import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/article_model.dart';
import '../models/user_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ===================== PROFIL PENGGUNA ===================== //

  Stream<UserModel> getUserProfileStream(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((snapshot) {
      if (snapshot.exists) {
        return UserModel.fromFirestore(snapshot.data()!, snapshot.id);
      } else {
        throw Exception('Data pengguna tidak ditemukan');
      }
    });
  }

  // ===================== ARTIKEL FAVORIT ===================== //

  Future<bool> isArticleFavorited(String userId, int articleId) async {
    final doc = await _db
        .collection('favorites')
        .doc('${userId}_$articleId')
        .get();
    return doc.exists;
  }

  // Menambahkan artikel ke favorit
  Future<void> addToFavorites(String userId, Article article) async {
    // Membuat Custom ID unik: gabungan userId dan articleId
    String docId = '${userId}_${article.id}';
    await _db
        .collection('favorites')
        .doc(docId)
        .set(article.toFirestore(userId));
  }

  Future<void> removeFromFavorites(String userId, int articleId) async {
    String docId = '${userId}_$articleId';
    await _db.collection('favorites').doc(docId).delete();
  }

  Stream<List<Article>> getFavoritesStream(String userId) {
    return _db
        .collection('favorites')
        .where('userId', isEqualTo: userId)
        .orderBy('savedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Article.fromFirestore(doc.data()))
              .toList(),
        );
  }
}
