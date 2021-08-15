import 'package:flutter/material.dart';
import 'package:parts_grading/gradeController/gradeBDY.dart';

import 'package:parts_grading/gradeController/listAutoBodyParts.dart';

class AutobodyFull extends StatefulWidget {
  final String selectedPart;
  final int index;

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

      damageDescription = chosenLocation +
          initialOfChosenDamageType +
          creditCardUnit.toString();
    });
  }

  void validateDamageLocation(String val) {
    setState(() {
      shrinkHeight = 190.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    var myAppBar = new AppBar(
      title: new Text(widget.selectedPart),
    );

    return new Scaffold(
      appBar: myAppBar,
      resizeToAvoidBottomInset: false,
      body: Builder(builder: (BuildContext context) {
        var orientation = MediaQuery.of(context).orientation;
        return Container(
          padding: EdgeInsets.fromLTRB(10, 10, 0, 0),
          width: MediaQuery.of(context).size.width,
          child: Flex(
            direction: orientation == Orientation.landscape
                ? Axis.horizontal
                : Axis.vertical,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Flexible(
                  //offstage: false,
                  flex: 4,
                  fit: FlexFit.tight,
                  child: Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                          //padding: EdgeInsets.fromLTRB(0,0,0,10),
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
                                          50) *
                                      0.55),
                              width: orientation == Orientation.landscape
                                  ? (MediaQuery.of(context).size.width) * 0.55
                                  : MediaQuery.of(context).size.width - 15.0,
                              child: Column(
                                children: <Widget>[
                                  Row(
                                    children: <Widget>[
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
                                                        myAppBar.preferredSize
                                                            .height) -
                                                    70)
                                                : ((MediaQuery.of(context)
                                                            .size
                                                            .height -
                                                        myAppBar.preferredSize
                                                            .height -
                                                        50) /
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
                                                    50.0,
                                            color: Colors.blue,
                                            padding: EdgeInsets.all(4),
                                            child: Image.asset(
                                                listautoBodyParts[widget.index]
                                                    .imagePath,
                                                fit: BoxFit.fill),
                                          ),
                                          onPressed: () {
                                            selectedPart =
                                                listautoBodyParts[widget.index];
                                          },
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )),
              Flexible(
                flex: 3,
                child: Container(
                  height: orientation == Orientation.landscape
                      ? ((MediaQuery.of(context).size.height -
                              myAppBar.preferredSize.height) -
                          70)
                      : ((MediaQuery.of(context).size.height -
                          myAppBar.preferredSize.height -
                          50)),
                  // height:400,
                  width: orientation == Orientation.landscape
                      ? (MediaQuery.of(context).size.width) * 0.58
                      : MediaQuery.of(context).size.width - 15.0,
                  margin: EdgeInsets.fromLTRB(10, 10, 10, 10),
//Keep
                  child: new GridView.count(
                      childAspectRatio: orientation == Orientation.landscape
                          ? ((MediaQuery.of(context).size.height -
                                      myAppBar.preferredSize.height) -
                                  70) /
                              ((MediaQuery.of(context).size.width) * 0.58)
                          : ((MediaQuery.of(context).size.height -
                                  myAppBar.preferredSize.height)) /
                              (MediaQuery.of(context).size.width - 15.0),
                      crossAxisCount: 3,
                      crossAxisSpacing: 8.0,
                      children: List.generate(
                          listautoBodyParts[widget.index]
                              .numberOfdamageLocations
                              .length, (index2) {
                        return Column(
                          children: <Widget>[
                            RaisedButton(
                              child: Container(
                                  height: 21.0,
                                  width: 10.0,
                                  margin: EdgeInsets.fromLTRB(10, 10, 10, 10),
                                  child: Text(
                                    listautoBodyParts[widget.index]
                                        .numberOfdamageLocations[index2]
                                        .toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  )),
                              onPressed: () {
                                chosenLocation = listautoBodyParts[widget.index]
                                    .numberOfdamageLocations[index2]
                                    .toString();
                                validateDamageLocation('0');
                                chosenPart = listautoBodyParts[widget.index]
                                    .partName
                                    .toString();
                                Navigator.pop(context, chosenLocation);
                              },
                            ),
                            // new Divider(height: 8.0, ),
                          ],
                        );
                      })),
                  //keep
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
