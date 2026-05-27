import 'package:flutter/material.dart';

class FormationSpot {
  final String id;
  final String label;
  final Offset offset;

  const FormationSpot({
    required this.id,
    required this.label,
    required this.offset,
  });
}

class FormationModel {
  final String name;
  final List<FormationSpot> spots;

  const FormationModel({required this.name, required this.spots});
}

