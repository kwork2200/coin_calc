import 'package:flutter/material.dart';

import '../models/formation_model.dart';

class FormationsData {
  static const List<FormationModel> formations = [
    FormationModel(
      name: '4-2-2-2 Formation',
      spots: [
        FormationSpot(id: 'F1', label: 'ST', offset: Offset(0.38, 0.18)),
        FormationSpot(id: 'F2', label: 'LW', offset: Offset(0.62, 0.18)),
        FormationSpot(id: 'M1', label: 'CM1', offset: Offset(0.3, 0.42)),
        FormationSpot(id: 'M2', label: 'CM2', offset: Offset(0.7, 0.42)),
        FormationSpot(id: 'M3', label: 'CM3', offset: Offset(0.45, 0.5)),
        FormationSpot(id: 'M4', label: 'RW', offset: Offset(0.55, 0.5)),
        FormationSpot(id: 'D1', label: 'LB', offset: Offset(0.22, 0.74)),
        FormationSpot(id: 'D2', label: 'CB1', offset: Offset(0.45, 0.74)),
        FormationSpot(id: 'D3', label: 'CB2', offset: Offset(0.55, 0.74)),
        FormationSpot(id: 'D4', label: 'RB', offset: Offset(0.78, 0.74)),
        FormationSpot(id: 'GK', label: 'GK', offset: Offset(0.5, 0.9)),
      ],
    ),
    FormationModel(
      name: '4-1-2-3 Formation',
      spots: [
        FormationSpot(id: 'F1', label: 'LW', offset: Offset(0.2, 0.18)),
        FormationSpot(id: 'F2', label: 'ST', offset: Offset(0.5, 0.15)),
        FormationSpot(id: 'F3', label: 'RW', offset: Offset(0.8, 0.18)),
        FormationSpot(id: 'M1', label: 'CM1', offset: Offset(0.5, 0.42)),
        FormationSpot(id: 'M2', label: 'CM2', offset: Offset(0.34, 0.36)),
        FormationSpot(id: 'M3', label: 'CM3', offset: Offset(0.66, 0.36)),
        FormationSpot(id: 'M4', label: 'DM', offset: Offset(0.5, 0.52)),
        FormationSpot(id: 'D1', label: 'LB', offset: Offset(0.22, 0.74)),
        FormationSpot(id: 'D2', label: 'CB1', offset: Offset(0.45, 0.74)),
        FormationSpot(id: 'D3', label: 'CB2', offset: Offset(0.55, 0.74)),
        FormationSpot(id: 'D4', label: 'RB', offset: Offset(0.78, 0.74)),
        FormationSpot(id: 'GK', label: 'GK', offset: Offset(0.5, 0.9)),
      ],
    ),
    FormationModel(
      name: '5-3-2 Formation',
      spots: [
        FormationSpot(id: 'F1', label: 'ST', offset: Offset(0.42, 0.18)),
        FormationSpot(id: 'F2', label: 'CF', offset: Offset(0.58, 0.18)),
        FormationSpot(id: 'M1', label: 'CM1', offset: Offset(0.3, 0.44)),
        FormationSpot(id: 'M2', label: 'CM2', offset: Offset(0.5, 0.42)),
        FormationSpot(id: 'M3', label: 'CM3', offset: Offset(0.7, 0.44)),
        FormationSpot(id: 'D1', label: 'LB', offset: Offset(0.16, 0.72)),
        FormationSpot(id: 'D2', label: 'CB1', offset: Offset(0.36, 0.74)),
        FormationSpot(id: 'D3', label: 'CB2', offset: Offset(0.5, 0.74)),
        FormationSpot(id: 'D4', label: 'CB3', offset: Offset(0.64, 0.74)),
        FormationSpot(id: 'D5', label: 'RB', offset: Offset(0.84, 0.72)),
        FormationSpot(id: 'GK', label: 'GK', offset: Offset(0.5, 0.9)),
      ],
    ),
    FormationModel(
      name: '4-2-1-3 Formation',
      spots: [
        FormationSpot(id: 'F1', label: 'LW', offset: Offset(0.2, 0.18)),
        FormationSpot(id: 'F2', label: 'ST', offset: Offset(0.5, 0.15)),
        FormationSpot(id: 'F3', label: 'RW', offset: Offset(0.8, 0.18)),
        FormationSpot(id: 'M1', label: 'AM', offset: Offset(0.5, 0.35)),
        FormationSpot(id: 'M2', label: 'CM1', offset: Offset(0.38, 0.54)),
        FormationSpot(id: 'M3', label: 'CM2', offset: Offset(0.62, 0.54)),
        FormationSpot(id: 'D1', label: 'LB', offset: Offset(0.22, 0.74)),
        FormationSpot(id: 'D2', label: 'CB1', offset: Offset(0.45, 0.74)),
        FormationSpot(id: 'D3', label: 'CB2', offset: Offset(0.55, 0.74)),
        FormationSpot(id: 'D4', label: 'RB', offset: Offset(0.78, 0.74)),
        FormationSpot(id: 'GK', label: 'GK', offset: Offset(0.5, 0.9)),
      ],
    ),
    FormationModel(
      name: '4-3-3 Formation',
      spots: [
        FormationSpot(id: 'F1', label: 'LW', offset: Offset(0.22, 0.18)),
        FormationSpot(id: 'F2', label: 'ST', offset: Offset(0.5, 0.15)),
        FormationSpot(id: 'F3', label: 'RW', offset: Offset(0.78, 0.18)),
        FormationSpot(id: 'M1', label: 'CM1', offset: Offset(0.3, 0.46)),
        FormationSpot(id: 'M2', label: 'CM2', offset: Offset(0.5, 0.42)),
        FormationSpot(id: 'M3', label: 'CM3', offset: Offset(0.7, 0.46)),
        FormationSpot(id: 'D1', label: 'LB', offset: Offset(0.22, 0.74)),
        FormationSpot(id: 'D2', label: 'CB1', offset: Offset(0.45, 0.74)),
        FormationSpot(id: 'D3', label: 'CB2', offset: Offset(0.55, 0.74)),
        FormationSpot(id: 'D4', label: 'RB', offset: Offset(0.78, 0.74)),
        FormationSpot(id: 'GK', label: 'GK', offset: Offset(0.5, 0.9)),
      ],
    ),
    FormationModel(
      name: '4-4-2 Formation',
      spots: [
        FormationSpot(id: 'F1', label: 'ST', offset: Offset(0.42, 0.18)),
        FormationSpot(id: 'F2', label: 'CF', offset: Offset(0.58, 0.18)),
        FormationSpot(id: 'M1', label: 'LM', offset: Offset(0.22, 0.42)),
        FormationSpot(id: 'M2', label: 'CM1', offset: Offset(0.4, 0.46)),
        FormationSpot(id: 'M3', label: 'CM2', offset: Offset(0.6, 0.46)),
        FormationSpot(id: 'M4', label: 'RM', offset: Offset(0.78, 0.42)),
        FormationSpot(id: 'D1', label: 'LB', offset: Offset(0.22, 0.74)),
        FormationSpot(id: 'D2', label: 'CB1', offset: Offset(0.45, 0.74)),
        FormationSpot(id: 'D3', label: 'CB2', offset: Offset(0.55, 0.74)),
        FormationSpot(id: 'D4', label: 'RB', offset: Offset(0.78, 0.74)),
        FormationSpot(id: 'GK', label: 'GK', offset: Offset(0.5, 0.9)),
      ],
    ),
  ];

  static FormationModel? byName(String name) {
    for (final f in formations) {
      if (f.name == name) return f;
    }
    return null;
  }
}
