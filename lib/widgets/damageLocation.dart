import 'package:flutter/material.dart';
import 'package:parts_grading/gradeController/gradeBDY.dart';
import 'dart:convert';
import 'dart:async';

import 'package:parts_grading/gradeController/listAutoBodyParts.dart';
import 'gradedAutoBodyPart.dart';

class DamageLocation extends StatefulWidget {
  DamageLocation({Key? key, this.index, this.chosenLocation}) : super(key: key);
  String? index = '0';
  String? chosenLocation = '0';
  @override
  _DamageLocationState createState() => _DamageLocationState();
}

class _DamageLocationState extends State<DamageLocation> {
  var listautoBodyParts = ListAutoBodayParts().listParts;
  List listDamageType = ListAutoBodayParts().damageType;
  GradeBDY? selectedPart;
  String chosenLocation = "?";
  String chosenPart = "?";
  String initialOfChosenDamageType = "";
  bool hideListView = false;
  String dropdownValue = "*Not Specified";
  double shrinkHeight = 0.0;

  void validateDamageLocation(String val) {
    setState(() {
      //hideListView = true;
      shrinkHeight = 190.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    var myAppBar = AppBar(
      title: const Text('AutoBody Parts'),
    );

    final unitController = TextEditingController();
    final locationController = TextEditingController();
    var listautoBodyParts = ListAutoBodayParts().listParts;
    var orientation = MediaQuery.of(context).orientation;
    return GridView.count(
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
            listautoBodyParts[int.parse(widget.index!)]
                .numberOfdamageLocations
                .length, (index2) {
          return Column(
            children: <Widget>[
              ElevatedButton(
                child: Container(
                    height: 21.0,
                    width: 10.0,
                    margin: EdgeInsets.fromLTRB(10, 10, 10, 10),
                    child: Text(
                      listautoBodyParts[int.parse(widget.index!)]
                          .numberOfdamageLocations[index2]
                          .toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    )),
                onPressed: () {
                  chosenLocation = listautoBodyParts[int.parse(widget.index!)]
                      .numberOfdamageLocations[index2]
                      .toString();
                  validateDamageLocation('0');
                  chosenPart = listautoBodyParts[int.parse(widget.index!)]
                      .partName
                      .toString();
                  setState(() {});
                  //Navigator.pop(context, chosenLocation);
                },
              ),
              // new Divider(height: 8.0, ),
            ],
          );
        }));
    //return Text('Test');
  }
}
