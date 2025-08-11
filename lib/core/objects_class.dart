import 'package:flutter/material.dart';

class Durationandprice {
  String? type;
  TextEditingController garagePrice = TextEditingController();
  TextEditingController garageDuration = TextEditingController();
  TextEditingController doorStepPrice = TextEditingController();
  TextEditingController doorStepDuration = TextEditingController();

  dispose() {
    garagePrice.dispose();
    garageDuration.dispose();
    doorStepPrice.dispose();
    doorStepDuration.dispose();
  }
}
