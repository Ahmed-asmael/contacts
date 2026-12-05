import 'package:flutter/widgets.dart';

class ContactModel {
  final String name;
  final String email;
  final String phone;
  final ImageProvider? image;

  ContactModel({
    required this.name,
    required this.email,
    required this.phone,
    this.image,
  });
}