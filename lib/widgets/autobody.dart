import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:parts_grading/gradeController/gradeBDY.dart';
import 'dart:convert';
import 'dart:async';

import 'package:parts_grading/gradeController/listAutoBodyParts.dart';

class Autobody extends StatefulWidget {
  @override
  _AutobodyState createState() => _AutobodyState();
}

class _AutobodyState extends State<Autobody> {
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

  String currentImage;

  String selectedPartImagePath;
  int numberOfdamageLocations = 0;
  int selectedDamageLocationNum = 0;
  //var listautoBodyParts = ListAutoBodayParts().listParts;

  String gradeBodypart = '_';
  String damageDescription = '_';
  int creditCardUnit = 0;
  String selectedPartName = 'Click Here';
  String damageType = 'Click Here';

  var listautoBodyParts = ListAutoBodayParts().listParts;
  GradeBDY selectedPart;

  void submitData(String val) {
    creditCardUnit = int.parse(unitController.text);
    if (creditCardUnit == null) {
      return;
    }
    setState(() {
      if (creditCardUnit >= 1) gradeBodypart = 'A';
      if (creditCardUnit > 1 && creditCardUnit < 2) gradeBodypart = 'B';
      if (creditCardUnit > 2) gradeBodypart = 'C';
      // String damageLetter  = damageTypesNcodes.keys.firstWhere(
      //         (k) => damageTypesNcodes[k] == damageType,
      //         orElse: () => null) ;
      String damageLetter = 'P';

      selectedDamageLocationNum = int.parse(locationController.text);

      damageDescription = selectedDamageLocationNum.toString() +
          damageLetter +
          creditCardUnit.toString();
    });
  }

  _imageAutoBodyPart(BuildContext context, int index) {
    return RaisedButton(
      child: Row(
        children: <Widget>[
          Image.asset(listautoBodyParts[index].imagePath),
        ],
      ),
      onPressed: () {
        selectedPart = listautoBodyParts[index];
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // var listautoBodyParts = buildListAutoBodyPart(imgFilesName);
    //BoxConstraints constraints;

    return new Scaffold(
        appBar: new AppBar(
          title: new Text('AutoBody Parts'),
        ),
        body: Builder(builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: <Widget>[
                Container(
                  child: Text('Damage Location'),
                ),
                Row(
                  children: <Widget>[
                    SizedBox(
                      height: 500,
                      width: 400,
                      child: ListView.builder(
                        itemCount: listautoBodyParts.length,

                        //shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return RaisedButton(
                            child: Container(
                              height: 400,
                              width: 400,
                              padding: EdgeInsets.all(4),
                              child: Image.asset(
                                  listautoBodyParts[index].imagePath,
                                  fit: BoxFit.fill),
                            ),
                            onPressed: () {
                              selectedPart = listautoBodyParts[index];
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Text('Location'),
                    Container(
                      width: 4,
                    ),
                    Container(
                      width: 100,
                      child: TextField(
                        controller: locationController,
                        onSubmitted: submitData,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Enter number'),
                      
                      ),
                    ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Text('Damage Unit'),
                    Container(
                      width: 4,
                    ),
                    Container(
                      width: 100,
                      child: TextField(
                        controller: unitController,
                        onSubmitted: submitData,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Enter number'),
                      
                      ),
                    ),
                  ],
                ),
                Container(
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text('Grade: '),
                          Text(gradeBodypart),
                        ],
                      ),
                      Row(
                        children: <Widget>[
                          Text('Damage Description: '),
                          Text(damageDescription),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        }));
  }
}
