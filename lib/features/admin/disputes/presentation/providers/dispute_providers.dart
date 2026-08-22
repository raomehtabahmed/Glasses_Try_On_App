import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/data/models/dispute_model.dart';
import 'package:eyewear_shop/data/repositories/dispute_repository.dart';

class DisputesFilter {
  final String? status;
  final int page;

  const DisputesFilter({this.status, this.page = 1});

  DisputesFilter copyWith({String? status, int? page}) {
    return DisputesFilter(
      status: status ?? this.status,
      page: page ?? this.page,
    );
  }
}

final disputesProvider =
    FutureProvider.family<DisputeResults, DisputesFilter>((ref, filter) async {
  final repo = DisputeRepository();
  if (filter.status != null && filter.status!.isNotEmpty) {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('disputes')
          .where('status', isEqualTo: filter.status)
          .orderBy('createdAt', descending: true)
          .limit(20)
          .get();
      final disputes =
          snapshot.docs.map((doc) => DisputeModel.fromJson(doc.data())).toList();
      return DisputeResults(
        disputes: disputes,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == 20,
      );
    } catch (_) {
      return const DisputeResults(disputes: [], hasMore: false);
    }
  }
  return repo.getOpenDisputes(pageSize: 20);
});

final disputeDetailProvider =
    FutureProvider.family<DisputeModel, String>((ref, disputeId) async {
  final repo = DisputeRepository();
  return repo.getDisputeById(disputeId);
});

final updateDisputeStatusProvider =
    FutureProvider.family<bool, Map<String, String>>((ref, params) async {
  final repo = DisputeRepository();
  await repo.updateDisputeStatus(
    disputeId: params['disputeId']!,
    status: params['status']!,
    note: params['note'],
  );
  return true;
});

final addDisputeMessageProvider =
    FutureProvider.family<bool, Map<String, String>>((ref, params) async {
  final repo = DisputeRepository();
  await repo.addDisputeMessage(
    disputeId: params['disputeId']!,
    senderId: params['senderId']!,
    senderRole: params['senderRole']!,
    message: params['message']!,
  );
  return true;
});
