import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pulse_care/core/di/dependancy_injection.dart';
import 'package:pulse_care/core/network/supabase/database/add_data.dart';
import 'package:pulse_care/core/network/supabase/database/get_data_with_spacific_id.dart';
import 'package:pulse_care/features/user/alarms/models/notification_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(NotificationsInitial());

  List<NotificationItem> notifications = [];
  final supabase = getIt<SupabaseClient>();

  getNotifications() async {
    try {
      emit(NotificationsLoading());
      final response = await getDataWithSpacificId(
        tableName: "notifications",
        primaryKey: "user_id",
        id: supabase.auth.currentUser!.id,
        orderBy: "created_at",
      );
      notifications =
          response.map((e) => NotificationItem.fromJson(e)).toList();
      emit(NotificationsLoaded());
    } catch (e) {
      emit(NotificationsFailure(error: e.toString()));
    }
  }

  Future<void> addNotification({
    required String title,
    required String message,
    String type = 'info',
  }) async {
    try {
      await addData(
        tableName: "notifications",
        data: {
          'user_id': supabase.auth.currentUser!.id,
          'title': title,
          'message': message,
          'type': type,
        },
      );
      await getNotifications();
    } catch (e) {
      emit(NotificationsFailure(error: e.toString()));
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await supabase
          .from('notifications')
          .update({'is_read': true})
          .eq('id', id);
      await getNotifications();
    } catch (e) {
      emit(NotificationsFailure(error: e.toString()));
    }
  }

  int get urgentCount =>
      notifications.where((n) => n.type == 'urgent').length;
  int get unreadCount => notifications.where((n) => !n.isRead).length;
}
