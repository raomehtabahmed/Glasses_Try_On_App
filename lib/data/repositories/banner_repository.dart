import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eyewear_shop/data/models/banner_model.dart';

class BannerRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<BannerModel>> getActiveBanners() async {
    try {
      final now = DateTime.now();
      final snapshot = await _firestore
          .collection('banners')
          .where('isActive', isEqualTo: true)
          .where('startDate', isLessThanOrEqualTo: now)
          .where('endDate', isGreaterThanOrEqualTo: now)
          .orderBy('priority', descending: false)
          .get();

      return snapshot.docs
          .map((doc) => BannerModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get active banners: $e');
    }
  }

  Future<List<BannerModel>> getAllBanners() async {
    try {
      final snapshot = await _firestore
          .collection('banners')
          .orderBy('priority', descending: false)
          .get();

      return snapshot.docs
          .map((doc) => BannerModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get all banners: $e');
    }
  }

  Future<void> addBanner(BannerModel banner) async {
    try {
      final docRef = _firestore.collection('banners').doc();
      final newBanner = banner.copyWith(id: docRef.id);
      await docRef.set(newBanner.toJson());
    } catch (e) {
      throw Exception('Failed to add banner: $e');
    }
  }

  Future<void> updateBanner(BannerModel banner) async {
    try {
      await _firestore
          .collection('banners')
          .doc(banner.id)
          .update(banner.toJson());
    } catch (e) {
      throw Exception('Failed to update banner: $e');
    }
  }

  Future<void> deleteBanner(String bannerId) async {
    try {
      await _firestore.collection('banners').doc(bannerId).delete();
    } catch (e) {
      throw Exception('Failed to delete banner: $e');
    }
  }
}
