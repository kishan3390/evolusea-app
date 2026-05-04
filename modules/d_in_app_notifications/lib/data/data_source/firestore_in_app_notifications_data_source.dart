import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:d_in_app_notifications/data/model/in_app_notification_data_dto.dart';
import 'package:injectable/injectable.dart';

const String _kNotificationsCollection = 'notifications';

@injectable
class FirestoreInAppNotificationsDataSource {
  final FirebaseFirestore _firestore;

  const FirestoreInAppNotificationsDataSource(this._firestore);

  Future<List<InAppNotificationDataDto>> getNotifications({
    required int page,
    required int pageSize,
  }) async {
    final Query<Map<String, dynamic>> query = _firestore.collection(_kNotificationsCollection).limit(pageSize);

    Query<Map<String, dynamic>> pagedQuery = query;
    if (page > 0) {
      final int previousItems = page * pageSize;
      final QuerySnapshot<Map<String, dynamic>> prevSnapshot = await query.limit(previousItems).get();
      if (prevSnapshot.docs.isNotEmpty) {
        final QueryDocumentSnapshot<Map<String, dynamic>> lastDoc = prevSnapshot.docs.last;
        pagedQuery = query.startAfterDocument(lastDoc);
      }
    }

    final QuerySnapshot<Map<String, dynamic>> notifications = await pagedQuery.get();
    return notifications.docs
        .map((QueryDocumentSnapshot<Map<String, dynamic>> e) => InAppNotificationDataDto.fromJson(e.data()))
        .toList(growable: false);
  }
}
