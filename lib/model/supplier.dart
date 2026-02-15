// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Supplier {
  int id;
  String firstName;
  String lastName;
  String companyName;
  String? agencyName;
  String? accountNumber;
  String? taxId;

  Supplier({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.companyName,
    this.agencyName,
    this.accountNumber,
    this.taxId,
  });

  Supplier copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? companyName,
    String? agencyName,
    String? accountNumber,
    String? taxId,
  }) {
    return Supplier(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      companyName: companyName ?? this.companyName,
      agencyName: agencyName ?? this.agencyName,
      accountNumber: accountNumber ?? this.accountNumber,
      taxId: taxId ?? this.taxId,
    );
  }


  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'companyName': companyName,
      'agencyName': agencyName,
      'accountNumber': accountNumber,
      'taxId': taxId,
    };
  }

  factory Supplier.fromMap(Map<String, dynamic> map) {
    return Supplier(
      id: map['id'] as int,
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      companyName: map['companyName'] as String,
      agencyName: map['agencyName'] != null ? map['agencyName'] as String : null,
      accountNumber: map['accountNumber'] != null ? map['accountNumber'] as String : null,
      taxId: map['taxId'] != null ? map['taxId'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Supplier.fromJson(String source) => Supplier.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return "$firstName $lastName";
  }
}
