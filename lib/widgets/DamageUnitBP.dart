import 'package:flutter/material.dart';
import 'gradedAutoBodyPart.dart';
import 'package:parts_grading/gradeController/gradeBDY.dart';
import 'dart:convert';
import 'dart:async';

import 'package:parts_grading/gradeController/listAutoBodyParts.dart';

import 'autobodyFull.dart';

class DamageUnitBP extends StatefulWidget {
  DamageUnitBP({Key? key, this.damageUnit}) : super(key: key);

  String? damageUnit = '0';

  @override
  _DamageUnitBPState createState() => _DamageUnitBPState();
}

class _DamageUnitBPState extends State<DamageUnitBP> {
  final unitController = TextEditingController();
  final locationController = TextEditingController();

  final damageTypesNcodes = {
    'B': 'Burn',
    'C': 'Crease',
    'D': 'Dent',
    'E': 'Bent',
    'F': 'Finish',
    'G': 'Gouge',
    'H': 'Hail',
    'J': 'Rip/Crack',
    'K': 'Buckle',
    'L': 'Lip',
    'P': 'Parking Lot Dings',
    'R': 'Rust on Surface',
    'S': 'Scratch-Surface Only',
    'T': 'Paint Problem',
    '*': 'Not Specified',
  };

  final damageTypes = [
    'Burn',
    'Crease',
    'Dent',
    'Bent',
    'Finish',
    'Gouge',
    'Hail',
    'Rip/Crack',
    'Buckle',
    'Lip',
    'Parking Lot Dings',
    'Rust on Surface',
    'Scratch-Surface Only',
    'Paint Problem',
    'Not Specified',
  ];

  final imgFilesName = [
    'front_clip',
    'radiator_support_cut',
    'grille1',
    'grille2',
    'front_bumper_header',
    'rear_bumper_end_panel',
    'hood',
    'fender',
    'front_door',
    'back_door',
    'rear_door',
    'rear_split_door',
    '2_dr_quarter',
    '4_dr_quarter',
    'suv_quarter_panel_2_dr',
    'suv_quarter_panel_4_dr',
    'pickup_truck_bedside',
    'pickup_truck_bed',
    'tailgate',
    'roof',
    'deck_lid',
    'hatch',
    'tailgate_2',
    'dashboard',
    'wheel_wheel_cover'
  ];

  String currentImage = "";

  String selectedPartImagePath = "";
  int numberOfdamageLocations = 0;
  // int selectedDamageLocationNum = 0;
  //var listautoBodyParts = ListAutoBodayParts().listParts;

  String gradeBodypart = '_';
  String damageDescription = '_';
  int creditCardUnit = 0;
  String selectedPartName = 'Click Here';
  String damageType = 'Click Here';

  var listautoBodyParts = ListAutoBodayParts().listParts;
  List listDamageType = ListAutoBodayParts().damageType;
  GradeBDY? selectedPart;
  String chosenLocation = "?";
  String chosenPart = "?";
  String initialOfChosenDamageType = "";
  bool hideListView = false;
  String dropdownValue = "*Not Specified";
  double shrinkHeight = 0.0;

  void submitData(String val) {
    creditCardUnit = int.parse(unitController.text);
    //if (creditCardUnit == null) {
    // return;
    //}
    setState(() {
      if (creditCardUnit >= 1) gradeBodypart = 'A';
      if (creditCardUnit > 1 && creditCardUnit < 2) gradeBodypart = 'B';
      if (creditCardUnit > 2) gradeBodypart = 'C';
      // String damageLetter  = damageTypesNcodes.keys.firstWhere(
      //         (k) => damageTypesNcodes[k] == damageType,
      //         orElse: () => null) ;

      //selectedDamageLocationNum = int.parse(locationController.text);

      damageDescription = chosenLocation +
          initialOfChosenDamageType +
          creditCardUnit.toString();
    });
    Navigator.pop(context, creditCardUnit.toString());
  }

  void validateDamageLocation(String val) {
    setState(() {
      //hideListView = true;
      shrinkHeight = 190.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Text('Damage Unit: ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )),
        Container(
          width: 4,
        ),
        Container(
          width: 120,
          child: TextField(
            controller: unitController,
            onSubmitted: submitData,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
                border: InputBorder.none, hintText: 'Click'),
            style: const TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ],
    );
  }
}
