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
 // int selectedDamageLocationNum = 0;
  //var listautoBodyParts = ListAutoBodayParts().listParts;

  String gradeBodypart = '_';
  String damageDescription = '_';
  int creditCardUnit = 0;
  String selectedPartName = 'Click Here';
  String damageType = 'Click Here';

  var listautoBodyParts = ListAutoBodayParts().listParts;
  List listDamageType =  ListAutoBodayParts().damageType;
  GradeBDY selectedPart;
  String chosenLocation ="";
  String initialOfChosenDamageType  = "";
   bool hideListView = false;
   String dropdownValue ="*Not Specified";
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

  void validateDamageLocation(String val){
    setState(() {
      //hideListView = true;
      shrinkHeight = 190.0;
    });
   

  }



  @override
  Widget build(BuildContext context) {
    // var listautoBodyParts = buildListAutoBodyPart(imgFilesName);
    //BoxConstraints constraints;

    var myAppBar = new AppBar(
      title: new Text('AutoBody Parts'),
    );

    return new Scaffold(
      appBar: myAppBar,

      body: Builder(builder: (BuildContext context) {
        return Container(
           //height: MediaQuery.of(context).size.height*0.7,
            width: MediaQuery
                .of(context)
                .size
                .width - 10.0,

            /////


            child: OrientationBuilder(
              builder: (context, orientation) {
                return GridView.count(
                  crossAxisCount: orientation == Orientation.landscape ? 2 : 1,
                  shrinkWrap: true,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: orientation == Orientation.landscape
                      ? MediaQuery.of(context).size.aspectRatio*0.64
                      : MediaQuery.of(context).size.aspectRatio * 2.3,
                  children: <Widget>[
                    Container(
                      //offstage: false,
                        height: orientation == Orientation.landscape ? ((MediaQuery
                            .of(context)
                            .size
                            .height - myAppBar.preferredSize.height)) : ((MediaQuery
                            .of(context)
                            .size
                            .height - myAppBar.preferredSize.height-80)/2),


                        child:
                        Container(
                          height: orientation == Orientation.landscape ? ((MediaQuery
                              .of(context)
                              .size
                              .height - myAppBar.preferredSize.height)) : ((MediaQuery
                              .of(context)
                              .size
                              .height - myAppBar.preferredSize.height-90)/2),

                          child: Column(
                            children: <Widget>[
                              Container(
                                child: Text('Damage Location'),
                              ),
                              Row(
                                children: <Widget>[

                                  Container(
                                    height: orientation == Orientation.landscape ? ((MediaQuery
                                        .of(context)
                                        .size
                                        .height - myAppBar.preferredSize.height)-60) : ((MediaQuery
                                        .of(context)
                                        .size
                                        .height - myAppBar.preferredSize.height-90)/2),


                                    width: orientation == Orientation.landscape ? (MediaQuery
                                        .of(context)
                                        .size
                                        .width - 20.0)/2 :MediaQuery
                                        .of(context)
                                        .size
                                        .width - 15.0,
                                    child: ListView.builder(
                                      itemCount: listautoBodyParts.length,

                                      //shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        return Column(
                                          children: <Widget>[
                                            Row(
                                              children: <Widget>[
                                                Flexible(
                                                  flex:1,
                                                  child: Container(
                                                    height: orientation == Orientation.landscape ? ((MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height - myAppBar.preferredSize.height)-70) : ((MediaQuery
                                                        .of(context)
                                                        .size
                                                        .height - myAppBar.preferredSize.height-90)/2),
                                                    // height:400,
                                                    width: 90,
                                                    child: new ListView.builder(
                                                      itemCount: listautoBodyParts[index]
                                                          .numberOfdamageLocations.length,
                                                      itemBuilder: (
                                                          BuildContext context,
                                                          int index2) {
                                                        return new Column(
                                                          children: <Widget>[

                                                            RaisedButton(
                                                              child: Container(
                                                                  height: 15.0,
                                                                  width: 10.0,
                                                                  child: Text(
                                                                      listautoBodyParts[index]
                                                                          .numberOfdamageLocations[index2]
                                                                          .toString())),
                                                              onPressed: () {
                                                                chosenLocation =
                                                                    listautoBodyParts[index]
                                                                        .numberOfdamageLocations[index2]
                                                                        .toString();
                                                                validateDamageLocation(
                                                                    '0');
                                                              },
                                                            ),
                                                            new Divider(height: 4.0),
                                                          ],
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                                Flexible(
                                                  flex:4,
                                                  child:  RaisedButton(
                                                    child: Container(
                                                      //height: 400 - shrinkHeight,
                                                      height: orientation == Orientation.landscape ? ((MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height - myAppBar.preferredSize.height)-70) : ((MediaQuery
                                                          .of(context)
                                                          .size
                                                          .height - myAppBar.preferredSize.height-90)/2),
                                                      width: MediaQuery
                                                          .of(context)
                                                          .size
                                                          .width - 138.0,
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
                                                    },
                                                  ),
                                                )



                                              ],
                                            ),
                                            new Divider(height: 10.0),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ) ,
                        )


                    ) ,
                    Container(
//                      height: ((MediaQuery
//                          .of(context)
//                          .size
//                          .height - myAppBar.preferredSize.height-24)/2),
                      child: Column(
                        children: <Widget>[
                          Flexible(
                            fit:FlexFit.tight ,
                            flex:1,
                            child: Row(
                              children: <Widget>[
                                Text('Location'),
                                Container(
                                  width: 4,
                                ),
                                Container(
                                  width: 100,
                                  child: Text(chosenLocation),
                                ),
                              ],
                            ) ,
                          ),

                          Flexible(
                            flex:1,
                            child: Row(
                              children: <Widget>[
                                Text('Damage Type'),
                                Container(
                                  width: 4,
                                ),
                                Container(
                                  width: 200,
                                  height:40.0,
                                  child: Center(
                                    child: DropdownButton<String>(
                                      value: dropdownValue,
                                      icon: Icon(Icons.arrow_downward),
                                      iconSize: 24,
                                      elevation: 16,
                                      style: TextStyle(
                                          color: Colors.deepPurple
                                      ),
                                      underline: Container(
                                        height: 2,
                                        color: Colors.deepPurpleAccent,
                                      ),
                                      onChanged: (String newValue) {
                                        setState(() {
                                          dropdownValue = newValue;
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
                                      ]
                                          .map<DropdownMenuItem<String>>((
                                          String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      })
                                          .toList(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            flex:1,
                            child:  Row(
                              children: <Widget>[
                                Text('Damage Unit'),
                                Container(
                                  width: 4,
                                ),
                                Container(
                                  width: 200,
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
                          ),

                          Flexible(
                            flex: 2,
                            child:   Container(
                              // height:16.0,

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
                            ) ,
                          ),




                        ],
                      ),
                    ),


                  ],
                );
              },
            ),
        );
      }),);
  }
  }

