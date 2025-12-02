import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  onButtonTap() {
    dynamic data = {
      "name": "${nameController.text}",
      "email": "${emailController.text}",
      "phone": "${phoneController.text}",
    };
    CollectionReference colref = FirebaseFirestore.instance.collection(
      "client",
    );
    colref.add(data);
    emailController.clear();
    nameController.clear();
    phoneController.clear();
  }
}
