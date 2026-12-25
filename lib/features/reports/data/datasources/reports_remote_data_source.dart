import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_ai_app/core/constants/firestore_collections.dart';
import 'package:flutter_ai_app/core/errors/exceptions.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

import '../../domain/entities/content_report.dart';

abstract class IReportsRemoteDataSource {
  Future<void> submitReport(ContentReport report);
}

class ReportsRemoteDataSourceImpl implements IReportsRemoteDataSource {
  ReportsRemoteDataSourceImpl({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  @override
  Future<void> submitReport(ContentReport report) async {
    if (_auth.currentUser == null) {
      throw AuthenticationException(CurrentL10n.strings.reportLoginRequired);
    }

    await _firestore
        .collection(FirestoreCollections.reports)
        .add(<String, Object?>{
          'messageText': report.messageText,
          'reason': report.reason.code,
          'note': report.note,
          'createdAt': FieldValue.serverTimestamp(),
        });
  }
}
