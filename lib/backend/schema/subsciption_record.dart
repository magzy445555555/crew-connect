import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SubsciptionRecord extends FirestoreRecord {
  SubsciptionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "product" field.
  String? _product;
  String get product => _product ?? '';
  bool hasProduct() => _product != null;

  // "payment" field.
  int? _payment;
  int get payment => _payment ?? 0;
  bool hasPayment() => _payment != null;

  // "paymentdate" field.
  DateTime? _paymentdate;
  DateTime? get paymentdate => _paymentdate;
  bool hasPaymentdate() => _paymentdate != null;

  // "paymentid" field.
  String? _paymentid;
  String get paymentid => _paymentid ?? '';
  bool hasPaymentid() => _paymentid != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _product = snapshotData['product'] as String?;
    _payment = castToType<int>(snapshotData['payment']);
    _paymentdate = snapshotData['paymentdate'] as DateTime?;
    _paymentid = snapshotData['paymentid'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('subsciption');

  static Stream<SubsciptionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SubsciptionRecord.fromSnapshot(s));

  static Future<SubsciptionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SubsciptionRecord.fromSnapshot(s));

  static SubsciptionRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SubsciptionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SubsciptionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SubsciptionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SubsciptionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SubsciptionRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSubsciptionRecordData({
  DocumentReference? user,
  String? product,
  int? payment,
  DateTime? paymentdate,
  String? paymentid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'product': product,
      'payment': payment,
      'paymentdate': paymentdate,
      'paymentid': paymentid,
    }.withoutNulls,
  );

  return firestoreData;
}

class SubsciptionRecordDocumentEquality implements Equality<SubsciptionRecord> {
  const SubsciptionRecordDocumentEquality();

  @override
  bool equals(SubsciptionRecord? e1, SubsciptionRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.product == e2?.product &&
        e1?.payment == e2?.payment &&
        e1?.paymentdate == e2?.paymentdate &&
        e1?.paymentid == e2?.paymentid;
  }

  @override
  int hash(SubsciptionRecord? e) => const ListEquality()
      .hash([e?.user, e?.product, e?.payment, e?.paymentdate, e?.paymentid]);

  @override
  bool isValidKey(Object? o) => o is SubsciptionRecord;
}
