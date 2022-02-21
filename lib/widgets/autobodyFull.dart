import 'package:flutter/material.dart';

import 'package:parts_grading/gradeController/gradeBDY.dart';

import 'package:parts_grading/gradeController/listAutoBodyParts.dart';

class AutobodyFull extends StatefulWidget {
  String? selectedPart = "";
  final int? index;
  AutobodyFull({this.selectedPart, this.index});

  @override
  _AutobodyFullState createState() => _AutobodyFullState();
}

class _AutobodyFullState extends State<AutobodyFull> {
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

  String? currentImage;

  String? selectedPartImagePath;
  int numberOfdamageLocations = 0;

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
  int currStep = 0;
  /*
  List<bool> visibilityArray = [true, false, false, false];

  void toggleVisibility(int index) {
    for (int i = 0; i < visibilityArray.length; i++) {
      if (index == i) {
        visibilityArray[i] = true;
      } else {
        visibilityArray[i] = false;
      }
    }
  }
*/
  void submitData(String val) {
    creditCardUnit = int.parse(unitController.text);
    //if (creditCardUnit == null) {
    // return;
    // }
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
  }

  void validateDamageLocation(String val) {
    setState(() {
      //hideListView = true;
      shrinkHeight = 190.0;
    });
  }

  Widget? paramWidget;

  @override
  Widget build(BuildContext context) {
    var myAppBar = AppBar(
      title: Text(widget.selectedPart!),
    );

    return Scaffold(
      appBar: myAppBar,
      resizeToAvoidBottomInset: false,
      body: Builder(builder: (BuildContext context) {
        var orientation = MediaQuery.of(context).orientation;
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Flex(
            direction: orientation == Orientation.landscape
                ? Axis.horizontal
                : Axis.vertical,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: ElevatedButton(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: Image.asset(
                              listautoBodyParts[widget.index!].imagePath!,
                              fit: BoxFit.scaleDown),
                        ),
                      ),
                      onPressed: () {
                        selectedPart = listautoBodyParts[widget.index!];
                      },
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: SizedBox(
                  height: 200,
                  width: 200,
                  child: GridView.count(
                      shrinkWrap: true,
                      mainAxisSpacing: 3,
                      crossAxisCount: 3,
                      crossAxisSpacing: 16,
                      children: List.generate(
                          listautoBodyParts[widget.index!]
                              .numberOfdamageLocations
                              .length, (index2) {
                        return Column(
                          children: <Widget>[
                            ElevatedButton(
                              child: Container(
                                  height: 21.0,
                                  width: 10.0,
                                  margin: EdgeInsets.all(4.0),
                                  child: Text(
                                    listautoBodyParts[widget.index!]
                                        .numberOfdamageLocations[index2]
                                        .toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  )),
                              onPressed: () {
                                chosenLocation =
                                    listautoBodyParts[widget.index!]
                                        .numberOfdamageLocations[index2]
                                        .toString();
                                validateDamageLocation('0');
                                chosenPart = listautoBodyParts[widget.index!]
                                    .partName
                                    .toString();
                                Navigator.pop(context, chosenLocation);
                              },
                            ),
                            // new Divider(height: 8.0, ),
                          ],
                        );
                      })),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
