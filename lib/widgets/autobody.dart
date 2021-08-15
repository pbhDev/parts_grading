import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:parts_grading/gradeController/gradeBDY.dart';

import 'package:parts_grading/gradeController/listAutoBodyParts.dart';

import 'autobodyFull.dart';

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

  String gradeBodypart = '_';
  String damageDescription = '_';
  int creditCardUnit = 0;
  String selectedPartName = 'Click Here';
  String damageType = 'Click Here';

  var listautoBodyParts = ListAutoBodayParts().listParts;
  List listDamageType = ListAutoBodayParts().damageType;
  GradeBDY selectedPart;
  String chosenLocation = "?";
  String chosenPart = "?";
  String initialOfChosenDamageType = "";
  bool hideListView = false;
  String dropdownValue = "*Not Specified";
  double shrinkHeight = 0.0;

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

  _navigateAndDisplaySelection(BuildContext context, int index) async {
    // Navigator.push returns a Future that completes after calling
    // Navigator.pop on the Selection Screen.
    var returnedText;

    try {
      returnedText = await Navigator.push(
        context,
        // Create the SelectionScreen in the next step.
        MaterialPageRoute(
            builder: (context) => AutobodyFull(
                  selectedPart: selectedPart.partName,
                  index: index,
                )),
      );
      if (returnedText == true) {
        returnedText = '?';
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
    var myAppBar = new AppBar(
      title: new Text('AutoBody Parts'),
    );

    return new Scaffold(
      appBar: myAppBar,
      resizeToAvoidBottomInset: false,
      body: Builder(builder: (BuildContext context) {
        var orientation = MediaQuery.of(context).orientation;
        return Container(
          padding: EdgeInsets.fromLTRB(10, 10, 0, 0),
          //height: MediaQuery.of(context).size.height*0.7,
          width: MediaQuery.of(context).size.width,

          child: Flex(
            direction: orientation == Orientation.landscape
                ? Axis.horizontal
                : Axis.vertical,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                  //offstage: false,
                  flex: 3,
                  fit: FlexFit.tight,
                  child: Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                          child: Text('Damage Location',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              )),
                        ),
                        Row(
                          children: <Widget>[
                            Container(
                              height: orientation == Orientation.landscape
                                  ? ((MediaQuery.of(context).size.height -
                                          myAppBar.preferredSize.height) -
                                      60)
                                  : ((MediaQuery.of(context).size.height -
                                          myAppBar.preferredSize.height -
                                          90) *
                                      0.6),
                              width: orientation == Orientation.landscape
                                  ? (MediaQuery.of(context).size.width) * 0.58
                                  : MediaQuery.of(context).size.width - 15.0,
                              child: ListView.builder(
                                itemCount: listautoBodyParts.length,

                                //shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  return Column(
                                    children: <Widget>[
                                      Row(
                                        children: <Widget>[
                                          Flexible(
                                            flex: 1,
                                            child: Container(
                                              height: orientation ==
                                                      Orientation.landscape
                                                  ? ((MediaQuery.of(context)
                                                              .size
                                                              .height -
                                                          myAppBar.preferredSize
                                                              .height) -
                                                      70)
                                                  : ((MediaQuery.of(context)
                                                              .size
                                                              .height -
                                                          myAppBar.preferredSize
                                                              .height -
                                                          90) /
                                                      2),
                                              width: 120,
                                              child: new ListView.builder(
                                                itemCount:
                                                    listautoBodyParts[index]
                                                        .numberOfdamageLocations
                                                        .length,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index2) {
                                                  return new Column(
                                                    children: <Widget>[
                                                      RaisedButton(
                                                        child: Container(
                                                            height: 21.0,
                                                            width: 10.0,
                                                            child: Text(
                                                              listautoBodyParts[
                                                                      index]
                                                                  .numberOfdamageLocations[
                                                                      index2]
                                                                  .toString(),
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 20,
                                                              ),
                                                            )),
                                                        onPressed: () {
                                                          chosenLocation =
                                                              listautoBodyParts[
                                                                      index]
                                                                  .numberOfdamageLocations[
                                                                      index2]
                                                                  .toString();
                                                          validateDamageLocation(
                                                              '0');
                                                          chosenPart =
                                                              listautoBodyParts[
                                                                      index]
                                                                  .partName
                                                                  .toString();
                                                        },
                                                      ),
                                                      new Divider(
                                                        height: 4.0,
                                                      ),
                                                    ],
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                          Flexible(
                                            flex: 4,
                                            child: RaisedButton(
                                              child: Container(
                                                //height: 400 - shrinkHeight,
                                                height: orientation ==
                                                        Orientation.landscape
                                                    ? ((MediaQuery.of(context)
                                                                .size
                                                                .height -
                                                            myAppBar
                                                                .preferredSize
                                                                .height) -
                                                        70)
                                                    : ((MediaQuery.of(context)
                                                                .size
                                                                .height -
                                                            myAppBar
                                                                .preferredSize
                                                                .height -
                                                            90) /
                                                        2),
                                                width: orientation ==
                                                        Orientation.landscape
                                                    ? MediaQuery.of(context)
                                                            .size
                                                            .width -
                                                        110.0
                                                    : MediaQuery.of(context)
                                                            .size
                                                            .width -
                                                        138.0,
                                                color: Colors.blue,
                                                padding: EdgeInsets.all(4),
                                                child: Image.asset(
                                                    listautoBodyParts[index]
                                                        .imagePath,
                                                    fit: BoxFit.fill),
                                              ),
                                              onPressed: () {
                                                selectedPart =
                                                    listautoBodyParts[index];
                                                chosenPart =
                                                    selectedPart.partName;
                                                _navigateAndDisplaySelection(
                                                    context, index);
                                              },
                                            ),
                                          )
                                        ],
                                      ),
                                      new Divider(
                                        height: 20.0,
                                        color: Colors.blue,
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )),
              Flexible(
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
                                Text('Location:  ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    )),
                                Container(
                                  width: 4,
                                ),
                                Container(
                                  //width: 100,
                                  child: Text(chosenLocation,
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontSize: 20,
                                      )),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            flex: orientation == Orientation.portrait ? 2 : 1,
                            fit: FlexFit.tight,
                            child: Row(
                              children: <Widget>[
                                Text('Part: ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    )),
                                Container(
                                  width: 4,
                                ),
                                Container(
                                  //width: 100,
                                  child: Text(chosenPart,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue,
                                        fontSize: 15,
                                      )),
                                ),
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
                          Text('Damage Type:',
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
                                icon: Icon(Icons.arrow_downward),
                                iconSize: 24,
                                elevation: 16,
                                style: TextStyle(
                                  color: Colors.deepPurple,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                                underline: Container(
                                  height: 2,
                                  color: Colors.deepPurpleAccent,
                                ),
                                onChanged: (String newValue) {
                                  setState(() {
                                    dropdownValue = newValue;
                                    initialOfChosenDamageType = dropdownValue[
                                        0]; //first character of the string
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
                                      style: TextStyle(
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
                          Text('Damage Unit: ',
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
                              decoration: InputDecoration(
                                  border: InputBorder.none, hintText: 'Click'),
                              style: TextStyle(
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
                      child: Container(
                        // height:16.0,

                        child: Column(
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Text('Grade: ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    )),
                                Text(gradeBodypart,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    )),
                              ],
                            ),
                            Row(
                              children: <Widget>[
                                Text('Damage Description: ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    )),
                                Text(damageDescription,
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    )),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
