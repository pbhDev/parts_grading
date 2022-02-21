import 'package:flutter/material.dart';

import 'autobodyFull.dart';
import 'DamageTypeBP.dart';
import 'DamageDescriptionBP.dart';
import 'DamageUnitBP.dart';
import 'damageLocation.dart';
import 'package:parts_grading/gradeController/listAutoBodyParts.dart';
import 'package:parts_grading/gradeController/gradeBDY.dart';

class GradedAutoBodyPart extends StatefulWidget {
  GradedAutoBodyPart({Key? key, this.index}) : super(key: key);
  String? index = '';
  @override
  _GradedAutoBodyPartState createState() => _GradedAutoBodyPartState();
}

class _GradedAutoBodyPartState extends State<GradedAutoBodyPart> {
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
  }

  void validateDamageLocation(String val) {
    setState(() {
      //hideListView = true;
      shrinkHeight = 190.0;
    });
  }

  Widget? paramWidget;
  _navigateAndDisplaySelection(
      BuildContext context, String index, String gradingParams) async {
    // Navigator.push returns a Future that completes after calling
    // Navigator.pop on the Selection Screen.

    switch (gradingParams) {
      case 'type':
        paramWidget = DamageTypeBP(
          key: ValueKey<int>(int.parse(index)),
          damageType: index.toString(),
        );
        break;
      case 'unit':
        paramWidget = DamageUnitBP(
          key: ValueKey<int>(int.parse(index)),
          damageUnit: index.toString(),
        );
        break;
      case 'description':
        paramWidget = DamageDescriptionBP(
          key: ValueKey<int>(int.parse(index)),
          damageDescription: index.toString(),
        );
        break;
      default:
        paramWidget = DamageLocation(
          key: ValueKey<int>(int.parse(index)),
          index: index.toString(),
        );
    }

    var returnedText;

    try {
      returnedText = await Navigator.push(
        context,
        // Create the SelectionScreen in the next step.
        MaterialPageRoute(builder: (context) => paramWidget!),
      );

      //deal with all diff types of returned values based on widget launched
      //one widget will be calling the next

      if (returnedText == null) {
        chosenLocation = '?';
      } else {
        //if the return value if of type bool,
        // convert it to a string so the app won't crash
        chosenLocation = returnedText.toString();
      }
    } catch (error) {}

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var myAppBar = AppBar(
      title: const Text('AutoBody Parts'),
    );
    var orientation = MediaQuery.of(context).orientation;
    return Flexible(
      flex: 2,
      fit: FlexFit.tight,
      child: Column(
        children: <Widget>[
          Flexible(
            fit: FlexFit.tight,
            flex: 1,
            child: Flex(
              direction: orientation == Orientation.portrait
                  ? Axis.horizontal
                  : Axis.vertical,
              children: <Widget>[
                Flexible(
                  flex: 1,
                  fit: FlexFit.loose,
                  child: Row(
                    children: <Widget>[
                      const Text('Location:  ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          )),
                      const SizedBox(
                        width: 4,
                      ),
                      Text(chosenLocation,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontSize: 20,
                          )),
                    ],
                  ),
                ),
                Flexible(
                  flex: orientation == Orientation.portrait ? 2 : 1,
                  fit: FlexFit.tight,
                  child: Row(
                    children: <Widget>[
                      const Text('Part: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          )),
                      const SizedBox(
                        width: 4,
                      ),
                      Text(chosenPart,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                            fontSize: 15,
                          )),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            flex: 1,
            child: Row(
              children: <Widget>[
                const Text('Damage Type:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    )),
                Container(
                  width: 4,
                ),
                Container(
                  //width: 170,
                  height: 40.0,
                  child: Center(
                    child: DropdownButton<String>(
                      value: dropdownValue,
                      icon: const Icon(Icons.arrow_downward),
                      iconSize: 24,
                      elevation: 16,
                      style: const TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      underline: Container(
                        height: 2,
                        color: Colors.deepPurpleAccent,
                      ),
                      onChanged: (String? newValue) {
                        setState(() {
                          dropdownValue = newValue!;
                          initialOfChosenDamageType =
                              dropdownValue[0]; //first character of the string
                        });
                      },
                      items: [
                        'Burn',
                        'Crease',
                        'Dent',
                        'Bent',
                        'Finish',
                        'Gouge',
                        'Hail',
                        'Rip_Crack',
                        'Buckle',
                        'Lip',
                        'Parking Lot Dings',
                        'Rust on Surface',
                        'Scratch-Surface Only',
                        'Paint Problem',
                        '*Not Specified',
                      ].map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: const TextStyle(
                              color: Colors.deepPurple,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            flex: 1,
            child: Row(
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
            ),
          ),
          Flexible(
            flex: 2,
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Text('Grade: ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        )),
                    Text(gradeBodypart,
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        )),
                  ],
                ),
                Row(
                  children: <Widget>[
                    const Text('Damage Description: ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        )),
                    Text(damageDescription,
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        )),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
