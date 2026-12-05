import 'package:flutter/widgets.dart';
import 'contact_model.dart';

List<ContactModel> sampleContacts() => [
  ContactModel(
    name: 'Leo Messi',
    email: 'leomessi.route@gmail.com',
    phone: '+200000000000',
    image: const AssetImage('assets/images/messi_trophy.png'),
  ),
  ContactModel(
    name: 'El-balf',
    email: 'elbalf.route@gmail.com',
    phone: '+201666666666',
    image: const AssetImage('assets/images/el_balf.png'),
  ),
  ContactModel(
    name: 'GOAT',
    email: 'leomessi.route@gmail.com',
    phone: '+200000000000',
    image: const AssetImage('assets/images/messi_goat.png'),
  ),
  ContactModel(
    name: 'Leo Messi',
    email: 'leomessi.route@gmail.com',
    phone: '+200000000000',
    image: const AssetImage('assets/images/man_red.png'),
  ),
];