// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SubsciptionStruct extends FFFirebaseStruct {
  SubsciptionStruct({
    DocumentReference? user,
    int? payment,
    String? product,
    DateTime? paymentdate,
    String? paymentid,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _user = user,
        _payment = payment,
        _product = product,
        _paymentdate = paymentdate,
        _paymentid = paymentid,
        super(firestoreUtilData);

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  set user(DocumentReference? val) => _user = val;

  bool hasUser() => _user != null;

  // "payment" field.
  int? _payment;
  int get payment => _payment ?? 0;
  set payment(int? val) => _payment = val;

  void incrementPayment(int amount) => payment = payment + amount;

  bool hasPayment() => _payment != null;

  // "product" field.
  String? _product;
  String get product => _product ?? '';
  set product(String? val) => _product = val;

  bool hasProduct() => _product != null;

  // "paymentdate" field.
  DateTime? _paymentdate;
  DateTime? get paymentdate => _paymentdate;
  set paymentdate(DateTime? val) => _paymentdate = val;

  bool hasPaymentdate() => _paymentdate != null;

  // "paymentid" field.
  String? _paymentid;
  String get paymentid => _paymentid ?? '';
  set paymentid(String? val) => _paymentid = val;

  bool hasPaymentid() => _paymentid != null;

  static SubsciptionStruct fromMap(Map<String, dynamic> data) =>
      SubsciptionStruct(
        user: data['user'] as DocumentReference?,
        payment: castToType<int>(data['payment']),
        product: data['product'] as String?,
        paymentdate: data['paymentdate'] as DateTime?,
        paymentid: data['paymentid'] as String?,
      );

  static SubsciptionStruct? maybeFromMap(dynamic data) => data is Map
      ? SubsciptionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'user': _user,
        'payment': _payment,
        'product': _product,
        'paymentdate': _paymentdate,
        'paymentid': _paymentid,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'user': serializeParam(
          _user,
          ParamType.DocumentReference,
        ),
        'payment': serializeParam(
          _payment,
          ParamType.int,
        ),
        'product': serializeParam(
          _product,
          ParamType.String,
        ),
        'paymentdate': serializeParam(
          _paymentdate,
          ParamType.DateTime,
        ),
        'paymentid': serializeParam(
          _paymentid,
          ParamType.String,
        ),
      }.withoutNulls;

  static SubsciptionStruct fromSerializableMap(Map<String, dynamic> data) =>
      SubsciptionStruct(
        user: deserializeParam(
          data['user'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['user'],
        ),
        payment: deserializeParam(
          data['payment'],
          ParamType.int,
          false,
        ),
        product: deserializeParam(
          data['product'],
          ParamType.String,
          false,
        ),
        paymentdate: deserializeParam(
          data['paymentdate'],
          ParamType.DateTime,
          false,
        ),
        paymentid: deserializeParam(
          data['paymentid'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SubsciptionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SubsciptionStruct &&
        user == other.user &&
        payment == other.payment &&
        product == other.product &&
        paymentdate == other.paymentdate &&
        paymentid == other.paymentid;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([user, payment, product, paymentdate, paymentid]);
}

SubsciptionStruct createSubsciptionStruct({
  DocumentReference? user,
  int? payment,
  String? product,
  DateTime? paymentdate,
  String? paymentid,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SubsciptionStruct(
      user: user,
      payment: payment,
      product: product,
      paymentdate: paymentdate,
      paymentid: paymentid,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SubsciptionStruct? updateSubsciptionStruct(
  SubsciptionStruct? subsciption, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    subsciption
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSubsciptionStructData(
  Map<String, dynamic> firestoreData,
  SubsciptionStruct? subsciption,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (subsciption == null) {
    return;
  }
  if (subsciption.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && subsciption.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final subsciptionData =
      getSubsciptionFirestoreData(subsciption, forFieldValue);
  final nestedData =
      subsciptionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = subsciption.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSubsciptionFirestoreData(
  SubsciptionStruct? subsciption, [
  bool forFieldValue = false,
]) {
  if (subsciption == null) {
    return {};
  }
  final firestoreData = mapToFirestore(subsciption.toMap());

  // Add any Firestore field values
  mapToFirestore(subsciption.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSubsciptionListFirestoreData(
  List<SubsciptionStruct>? subsciptions,
) =>
    subsciptions?.map((e) => getSubsciptionFirestoreData(e, true)).toList() ??
    [];
