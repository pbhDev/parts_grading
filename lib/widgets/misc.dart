import 'package:flutter/material.dart';
import 'package:parts_grading/widgets/miscPartGrading.dart';
import 'package:parts_grading/models/partsAll.dart';

class Misc extends StatefulWidget {
  const Misc({Key? key}) : super(key: key);

  @override
  _MiscState createState() => _MiscState();
}

class _MiscState extends State<Misc> {
  var miscPartTypes = PartsAll.miscParts;

  @override
  Widget build(BuildContext context) {
    var myAppBar = AppBar(
      title: const Text('Miscellaneous Parts'),
    );
    var deviceHeight = MediaQuery.of(context).size.height;
    var deviceWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: myAppBar,
      body: Builder(builder: (BuildContext context) {
        return Center(
          child: Container(
            padding: const EdgeInsets.all(10.0),
            width: deviceWidth,
            height: deviceHeight,
            child: Column(
              //list parts
              children: <Widget>[
                //sorting buttons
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
                                  10,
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
                              miscPartTypes.sort((a, b) => a.keys.first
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
                                  10,
                              //width: 163.0,
                              child: const Center(
                                child: FittedBox(
                                    child: Text('  Sort by Names   ')),
                              ),
                            ),
                            onPressed: () {
                              miscPartTypes.sort((a, b) => a.values.first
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
                  child: ListView.builder(
                    itemCount: PartsAll.miscParts.length,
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
                                    PartsAll.miscParts[index1].keys.first
                                            .toString() +
                                        ' : ' +
                                        PartsAll.miscParts[index1].values.first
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
                              var selectedPart = PartsAll
                                  .miscParts[index1].keys.first
                                  .toString();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MiscPartGrading(
                                      selectedPart: selectedPart),
                                ),
                              );
                            },
                          ),
                          const Divider(height: 4.0),
                        ],
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
