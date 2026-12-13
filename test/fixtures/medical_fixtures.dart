import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'management_fixtures.dart' show envelope;

// Shapes exactly as the API schema (`/api/v1/schema/`) defines them.

Map<String, dynamic> attachmentJson(
  String id, {
  String kind = 'prescription',
  String createdAt = '2026-03-14T09:00:00Z',
}) => {
  'id': id,
  'kind': kind,
  'created_at': createdAt,
  'download_path': '/api/v1/medical-records/attachments/$id/download/',
};

Map<String, dynamic> conditionJson(
  String id, {
  String label = 'ضغط الدم المرتفع',
  String status = 'active',
  String source = 'patient',
  String attribution = 'أضافه المريض',
  String? doctorName,
  bool confirmed = false,
  bool canChangeStatus = true,
  String? diagnosedAt = '2025-01-10',
  String statusNote = '',
}) => {
  'id': id,
  'label': label,
  'status': status,
  'source': source,
  'doctor': doctorName == null ? null : 'doc-1',
  'doctor_name': doctorName,
  'attribution': attribution,
  'is_doctor_confirmed': confirmed,
  'diagnosed_at': diagnosedAt,
  'originating_record': null,
  'status_changed_at': status == 'resolved' ? '2026-01-01T08:00:00Z' : null,
  'status_changed_by_name': null,
  'status_note': statusNote,
  'can_change_status': canChangeStatus,
  'created_at': '2025-01-10T08:00:00Z',
};

Map<String, dynamic> medicationJson(
  String id, {
  String name = 'ميتفورمين',
  String dosage = '500 مجم',
  String instructions = 'قرص بعد الإفطار',
  String status = 'active',
  String source = 'patient',
  String attribution = 'أضافه المريض',
  String? prescriberName,
  String? startedAt = '2025-02-01',
}) => {
  'id': id,
  'name': name,
  'dosage': dosage,
  'instructions': instructions,
  'status': status,
  'source': source,
  'prescribed_by': prescriberName == null ? null : 'doc-1',
  'prescriber_name': prescriberName,
  'attribution': attribution,
  'is_doctor_confirmed': source == 'doctor',
  'started_at': startedAt,
  'originating_record': null,
  'supersedes': null,
  'status_changed_at': null,
  'status_changed_by_name': null,
  'status_note': '',
  'created_at': '2025-02-01T08:00:00Z',
};

Map<String, dynamic> briefJson({
  List<Map<String, dynamic>> conditions = const [],
  List<Map<String, dynamic>> resolved = const [],
  List<Map<String, dynamic>> medications = const [],
  List<Map<String, dynamic>> prescriptions = const [],
}) => {
  'conditions': conditions,
  'medications': medications,
  'recent_prescriptions': prescriptions,
  'resolved_conditions': resolved,
};

Map<String, dynamic> recordJson(
  String id, {
  String description = 'صداع متكرر منذ أسبوع.',
  String treatment = '',
  String recordDate = '2026-03-14',
  String source = 'patient',
  String? doctorName,
  String attribution = 'أضافه المريض',
  bool confirmed = false,
  String? booking,
  List<Map<String, dynamic>> attachments = const [],
  List<Map<String, dynamic>> amendments = const [],
  String? amends,
  bool locked = false,
  bool canEdit = true,
  bool canAmend = true,
}) => {
  'id': id,
  'clinical_description': description,
  'treatment_text': treatment,
  'record_date': recordDate,
  'source': source,
  'doctor': doctorName == null ? null : 'doc-1',
  'doctor_name': doctorName,
  'attribution': attribution,
  'is_doctor_confirmed': confirmed,
  'booking': booking,
  'attachments': attachments,
  'amendments': amendments,
  'amends': amends,
  'is_locked': locked,
  'can_edit': canEdit,
  'can_amend': canAmend,
  'created_at': '${recordDate}T10:00:00Z',
};

/// A one-pixel PNG.
final pngBytes = Uint8List.fromList(
  base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
  ),
);

/// One request as the server saw it.
typedef SeenRequest = ({
  String method,
  String path,
  Map<String, dynamic> query,
  Object? body,
});

/// `/patients/me/…` and the attachment download, served from fields a test can
/// change, recording every request.
class MedicalServer {
  MedicalServer(Dio dio) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, handler) async {
          Response<dynamic> reply(Object? body, [int status = 200]) =>
              Response(requestOptions: o, statusCode: status, data: body);
          void reject(int status, [Object? body]) => handler.reject(
            DioException.badResponse(
              statusCode: status,
              requestOptions: o,
              response: reply(body ?? envelope(null), status),
            ),
            true,
          );

          requests.add((
            method: o.method,
            path: o.path,
            query: Map<String, dynamic>.from(o.queryParameters),
            body: o.data,
          ));
          final gate = gates[o.path];
          if (gate != null) await gate.future;
          final failure = failures['${o.method} ${o.path}'] ?? failures[o.path];
          if (failure != null) return reject(failure.$1, failure.$2);

          if (o.path == '/auth/me/') {
            return handler.resolve(reply(envelope(me)));
          }
          if (o.path == '/patients/me/clinical-brief/') {
            final own = briefByToken[o.headers['Authorization']];
            return handler.resolve(reply(envelope(own ?? brief)));
          }
          if (o.path == '/patients/me/medical-records/' && o.method == 'GET') {
            final page = int.parse('${o.queryParameters['page'] ?? 1}');
            final size = int.parse('${o.queryParameters['page_size'] ?? 20}');
            final items = records.skip((page - 1) * size).take(size).toList();
            final pages = records.isEmpty ? 1 : (records.length / size).ceil();
            return handler.resolve(
              reply(
                envelope(
                  items,
                  meta: {
                    'pagination': {
                      'count': records.length,
                      'page': page,
                      'pages': pages,
                      'page_size': size,
                      'next': null,
                      'previous': null,
                    },
                  },
                ),
              ),
            );
          }
          final download = RegExp(
            r'^/medical-records/attachments/([^/]+)/download/$',
          ).firstMatch(o.path);
          if (download != null) {
            final file = files[download[1]];
            if (file == null) return reject(404);
            return handler.resolve(
              Response(
                requestOptions: o,
                statusCode: 200,
                data: file.$1,
                headers: Headers.fromMap({
                  Headers.contentTypeHeader: [file.$2],
                }),
              ),
            );
          }
          if (o.method == 'DELETE') {
            return handler.resolve(
              Response(requestOptions: o, statusCode: 204),
            );
          }
          if (o.method == 'POST' || o.method == 'PATCH') {
            // The write endpoints echo what was sent.
            return handler.resolve(reply(envelope(o.data)));
          }
          handler.next(o);
        },
      ),
    );
  }

  Map<String, dynamic> me = const {};
  Map<String, dynamic> brief = briefJson();

  /// A brief per session, by `Authorization` header: whose data a request
  /// gets depends on the token it carried, as on the real server.
  final briefByToken = <String, Map<String, dynamic>>{};
  List<Map<String, dynamic>> records = [];

  /// Attachment id → (bytes, content type).
  Map<String, (List<int>, String)> files = {};

  /// `'METHOD /path/'` or `'/path/'` → (status, body).
  final failures = <String, (int, Object?)>{};
  final gates = <String, Completer<void>>{};
  final requests = <SeenRequest>[];

  Iterable<SeenRequest> to(String method, String path) =>
      requests.where((r) => r.method == method && r.path == path);
}
