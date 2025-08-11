import 'package:flutter/material.dart';

extension Widgetextension on Widget {
  get borderBox => Container(
    padding: EdgeInsets.all(15),
    margin: EdgeInsets.only(bottom: 15),
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(),
      borderRadius: BorderRadius.circular(12),
    ),
    child: this,
  );
}
