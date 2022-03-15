import 'package:flutter/material.dart';
import 'package:parts_grading/models/autoBodyPart.dart';

import 'package:parts_grading/models/partsAll.dart';

class AutoBodyFull extends StatefulWidget {
  final String? selectedPart;
  final int? index;
  const AutoBodyFull({this.selectedPart, this.index});

  @override
  _AutoBodyFullState createState() => _AutoBodyFullState();
}

class _AutoBodyFullState extends State<AutoBodyFull> {
  final unitController = TextEditingController();
  final locationController = TextEditingController();

  int numberOfDamageLocations = 0;

  String selectedPartName = 'Click Here';
  String damageType = 'Click Here';

  var listAutoBodyParts = PartsAll().damageLocationImages;
  List listDamageType = PartsAll().damageType;
  AutoBodyPart? selectedPart;
  String chosenLocation = "?";
  String chosenPart = "?";

/*
  void validateDamageLocation(String val) {
    setState(() {
      //hideListView = true;
      shrinkHeight = 190.0;
    });
  }
*/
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
                              listAutoBodyParts[widget.index!].imagePath!,
                              fit: BoxFit.scaleDown),
                        ),
                      ),
                      onPressed: () {
                        selectedPart = listAutoBodyParts[widget.index!];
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
                          listAutoBodyParts[widget.index!]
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
                                    listAutoBodyParts[widget.index!]
                                        .numberOfdamageLocations[index2]
                                        .toString(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  )),
                              onPressed: () {
                                chosenLocation =
                                    listAutoBodyParts[widget.index!]
                                        .numberOfdamageLocations[index2]
                                        .toString();
                                // validateDamageLocation('0');
                                chosenPart = listAutoBodyParts[widget.index!]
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
