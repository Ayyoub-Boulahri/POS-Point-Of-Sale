// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:pos/model/recompenses.dart';

import 'payment_type.dart';

class Client {
  int id;
  String firstName;
  String lastName;
  int? gender;
  String? phoneNumber;
  String email;
  String? address1;
  String? address2;
  String? state;
  String? city;
  int? zip;
  String? country;
  double totalPurchases;
  double outstandingBalance;
  PaymentType paymentType;
  String? company;
  String?
      accountNumber; // Assuming #Compte in the form represents account number
  String? taxIdentifier;
  String? comments;
  double? discount;
  bool
      isPercentageDiscount; // True for percentage discount, false for fixed discount
  Recompenses recompenses;
  int? point;
  bool agreement; // Assuming Accord d'enregistrement
  DateTime? dateTime;
  bool taxable;

  Client({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.gender,
    this.phoneNumber,
    required this.email,
    this.address1,
    this.address2,
    this.state,
    this.city,
    this.zip,
    this.country,
    this.totalPurchases = 0.0,
    this.outstandingBalance = 0.0,
    required this.paymentType,
    this.company,
    this.accountNumber,
    this.taxIdentifier,
    this.comments,
    this.discount,
    this.isPercentageDiscount = false,
    this.recompenses = Recompenses.aucun,
    this.point,
    this.agreement = false,
    this.dateTime,
    this.taxable = false,
  });

  Client copyWith({
    int? id,
    String? firstName,
    String? lastName,
    int? gender,
    String? phoneNumber,
    String? email,
    String? address1,
    String? address2,
    String? state,
    String? city,
    int? zip,
    String? country,
    double? totalPurchases,
    double? outstandingBalance,
    PaymentType? paymentType,
    String? company,
    String? accountNumber,
    String? taxIdentifier,
    String? comments,
    double? discount,
    bool? isPercentageDiscount,
    Recompenses? recompenses,
    int? point,
    bool? agreement,
    DateTime? dateTime,
    bool? taxable,
  }) {
    return Client(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      gender: gender ?? this.gender,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address1: address1 ?? this.address1,
      address2: address2 ?? this.address2,
      state: state ?? this.state,
      city: city ?? this.city,
      zip: zip ?? this.zip,
      country: country ?? this.country,
      totalPurchases: totalPurchases ?? this.totalPurchases,
      outstandingBalance: outstandingBalance ?? this.outstandingBalance,
      paymentType: paymentType ?? this.paymentType,
      company: company ?? this.company,
      accountNumber: accountNumber ?? this.accountNumber,
      taxIdentifier: taxIdentifier ?? this.taxIdentifier,
      comments: comments ?? this.comments,
      discount: discount ?? this.discount,
      isPercentageDiscount: isPercentageDiscount ?? this.isPercentageDiscount,
      recompenses: recompenses ?? this.recompenses,
      point: point ?? this.point,
      agreement: agreement ?? this.agreement,
      dateTime: dateTime ?? this.dateTime,
      taxable: taxable ?? this.taxable,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'gender': gender,
      'phoneNumber': phoneNumber,
      'email': email,
      'address1': address1,
      'address2': address2,
      'state': state,
      'city': city,
      'zip': zip,
      'country': country,
      'totalPurchases': totalPurchases,
      'outstandingBalance': outstandingBalance,
      'paymentType': paymentType.index,
      'company': company,
      'accountNumber': accountNumber,
      'taxIdentifier': taxIdentifier,
      'comments': comments,
      'discount': discount,
      'isPercentageDiscount': isPercentageDiscount,
      'recompenses': recompenses,
      'point': point,
      'agreement': agreement,
      'date': dateTime,
      'Taxable': taxable,
    };
  }

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
        id: map['id'] as int,
        firstName: map['firstName'] as String,
        lastName: map['lastName'] as String,
        gender: map['gender'] as int?,
        phoneNumber: map['phoneNumber'] as String?,
        email: map['email'] as String,
        address1: map['address1'] as String?,
        address2: map['address2'] as String?,
        state: map['state'] as String?,
        city: map['city'] as String?,
        zip: map['zip'] as int?,
        country: map['country'] as String?,
        totalPurchases: (map['totalPurchases'] as num?)!.toDouble(),
        outstandingBalance: (map['outstandingBalance'] as num?)!.toDouble(),
        paymentType: PaymentType.values[map['paymentType'] ??
            0], // Utiliser une valeur par défaut si `paymentType` est absent
        company: map['company'] as String?,
        accountNumber: map['accountNumber'] as String?,
        taxIdentifier: map['taxIdentifier'] as String?,
        comments: map['comments'] as String?,
        discount: map['discount']?.toDouble(),
        isPercentageDiscount: map['isPercentageDiscount'] as bool? ?? false,
        agreement: map['agreement'] as bool? ?? false,
        recompenses: Recompenses.values[map['recompenses'] ?? 0],
        point: map['point'] as int?,
        dateTime: map['date'] != null ? DateTime.parse(map['date']) : null,
        taxable: map['Taxable'] as bool? ?? false);
  }

  String toJson() => json.encode(toMap());

  @override
  String toString() {
    return '$firstName $lastName';
  }

// factory Person.fromJson(String source) => Person.fromMap(json.decode(source) as Map<String, dynamic>);
}
