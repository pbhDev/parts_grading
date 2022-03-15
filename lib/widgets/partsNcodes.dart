import 'package:flutter/material.dart';
import 'package:parts_grading/widgets/mechanical.dart';
import 'package:parts_grading/widgets/autoBody.dart';
import 'package:parts_grading/widgets/miscPartGrading.dart';
import 'package:parts_grading/models/partsAll.dart';

class PartsNcodes extends StatefulWidget {
  const PartsNcodes({Key? key}) : super(key: key);

  @override
  _PartCodesState createState() => _PartCodesState();
}

class _PartCodesState extends State<PartsNcodes> {
  static var listPartsAll = PartsAll.listPartsAll;

  @override
  Widget build(BuildContext context) {
    var selectedPart;
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Parts'),
      ),
      body: Builder(builder: (BuildContext context) {
        var myAppBar = AppBar(
          title: const Text('All Parts'),
        );
        var deviceHeight = MediaQuery.of(context).size.height;
        var deviceWidth = MediaQuery.of(context).size.width;

        return Center(
          child: Container(
            padding: const EdgeInsets.all(10.0),
            width: deviceWidth,
            height: deviceHeight,
            child: Column(
              //list parts
              children: <Widget>[
                SizedBox(
                  height: deviceHeight / 10,
                  child: Row(
                      //sorting Buttons
                      children: <Widget>[
                        Flexible(
                          flex: 1,
                          fit: FlexFit.tight,
                          child: ElevatedButton(
                            style: TextButton.styleFrom(
                              primary: Colors.yellowAccent,
                              backgroundColor: Colors.black12,
                            ),
                            child: SizedBox(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              //width: 163.0,
                              child: const Center(
                                child: FittedBox(
                                  child: Text(
                                    'Sort by Part Codes',
                                  ),
                                ),
                              ),
                            ),
                            onPressed: () {
                              listPartsAll.sort((a, b) => a.keys.first
                                  .toString()
                                  .compareTo(b.keys.first.toString()));
                              setState(() {});
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        Flexible(
                          flex: 1,
                          fit: FlexFit.tight,
                          child: ElevatedButton(
                            style: TextButton.styleFrom(
                              primary: Colors.amberAccent,
                              backgroundColor: Colors.black12,
                            ),
                            child: SizedBox(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              //width: 163.0,
                              child: const Center(
                                  child: FittedBox(
                                child: Text('  Sort by Names   '),
                              )),
                            ),
                            onPressed: () {
                              listPartsAll.sort((a, b) => a.values.first
                                  .toString()
                                  .compareTo(b.values.first.toString()));
                              setState(() {});
                            },
                          ),
                        ),
                      ]),
                ),
                const SizedBox(height: 4.0),
                Expanded(
                  //Displays list all parts
                  child: ListView.builder(
                    itemCount: listPartsAll.length,
                    itemBuilder: (BuildContext context, int index1) {
                      return Column(
                        children: <Widget>[
                          ElevatedButton(
                            child: SizedBox(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              width: deviceWidth - 10,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: FittedBox(
                                  child: Text(
                                    listPartsAll[index1].keys.first.toString() +
                                        ' : ' +
                                        listPartsAll[index1]
                                            .values
                                            .first
                                            .toString(),
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            onPressed: () {
                              selectedPart = listPartsAll[index1].keys.first;

                              // var listPartsAll = [...bodyPartTypes, ...miscPartTypes, ...mechanicalPartTypes ];
                              if (PartsAll.bodyParts
                                  .containsKey(selectedPart)) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AutoBody(
                                      selectedPartCode: selectedPart.toString(),
                                    ),
                                  ),
                                );
                              } else if (PartsAll.mechanicalParts
                                  .containsKey(selectedPart)) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Mechanical(),
                                  ),
                                );
                              } else if (PartsAll.miscPartsList
                                  .containsKey(selectedPart)) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MiscPartGrading(
                                        selectedPart: selectedPart),
                                  ),
                                );
                              }
                            },
                          ),
                          const Divider(height: 4.0),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
