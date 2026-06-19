import 'dart:convert' show jsonDecode, jsonEncode;

import 'package:firebase_messaging/firebase_messaging.dart';

/// One row in the in-app notification inbox (persisted locally).
class StoredPushNotification {
  const StoredPushNotification({
    required this.id,
    required this.title,
    required this.body,
    this.route,
    required this.receivedAtMs,
    this.read = false,
  });

  final String id;
  final String title;
  final String body;
  final String? route;
  final int receivedAtMs;
  final bool read;

  StoredPushNotification copyWith({
    String? id,
    String? title,
    String? body,
    String? route,
    int? receivedAtMs,
    bool? read,
  }) {
    return StoredPushNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      route: route ?? this.route,
      receivedAtMs: receivedAtMs ?? this.receivedAtMs,
      read: read ?? this.read,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
        'id': id,
        'title': title,
        'body': body,
        'route': route,
        'receivedAtMs': receivedAtMs,
        'read': read,
      };

  static StoredPushNotification fromJson(Map<String, dynamic> json) {
    return StoredPushNotification(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'NebulaQuiz AI',
      body: json['body'] as String? ?? '',
      route: json['route'] as String?,
      receivedAtMs: (json['receivedAtMs'] as num?)?.toInt() ?? 0,
      read: json['read'] as bool? ?? false,
    );
  }

  static String encodeList(List<StoredPushNotification> list) {
    return jsonEncode(list.map((StoredPushNotification e) => e.toJson()).toList());
  }

  static List<StoredPushNotification> decodeList(String? raw) {
    if (raw == null || raw.isEmpty) {
      return <StoredPushNotification>[];
    }
    try {
      final Object? decoded = jsonDecode(raw);
      if (decoded is! List<Object?>) {
        return <StoredPushNotification>[];
      }
      final List<StoredPushNotification> out = <StoredPushNotification>[];
      for (final Object? item in decoded) {
        if (item is Map) {
          out.add(StoredPushNotification.fromJson(Map<String, dynamic>.from(item)));
        }
      }
      return out;
    } on Object {
      return <StoredPushNotification>[];
    }
  }

  static StoredPushNotification fromRemoteMessage(RemoteMessage message) {
    final String title =
        message.notification?.title ?? message.data['title']?.toString() ?? 'NebulaQuiz AI';
    final String body =
        message.notification?.body ?? message.data['body']?.toString() ?? '';
    final String? rawRoute = message.data['route']?.toString();
    final String? route = (rawRoute == null || rawRoute.isEmpty) ? null : rawRoute;
    final String id = message.messageId?.isNotEmpty == true
        ? message.messageId!
        : '${DateTime.now().millisecondsSinceEpoch}_${title.hashCode}_${body.hashCode}';
    return StoredPushNotification(
      id: id,
      title: title,
      body: body,
      route: route,
      receivedAtMs: DateTime.now().millisecondsSinceEpoch,
      read: false,
    );
  }
}
