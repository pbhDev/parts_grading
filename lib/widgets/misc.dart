import 'package:flutter/material.dart';
import 'package:parts_grading/widgets/miscPartGrading.dart';

class Misc extends StatefulWidget {
  @override
  _MiscState createState() => _MiscState();
}

class _MiscState extends State<Misc> {
  static var miscPartTypes = [
    {'253': 'Airbag'},
    {'251': 'Dash Panel'},
    {'270': 'Windshield Glass'},
    {'275': 'Back Glass'},
    {'277': 'Door Glass, Front'},
    {'278': 'Door Glass, Rear'},
    {'279': 'Door Vent Glass, Rear'},
    {'280': 'Door Vent Glass, Front'},
    {'284': 'Quarter Glass'},
    {'288': 'Roof Glass'},
    {'114': 'Headlamp Assembly'},
    {'116': 'Front Lamp'},
    {'166': 'Tail Lamp'},
    {'168': 'Side Marker Lamps, Rear'},
    {'176': 'High Mounted Stop Lamp'},
    {'630': 'Headlamp Door/Cover'},
    {'128': 'Side View Mirror'},
    {'560': 'Wheel'},
    {'570': 'Wheel Cover'},
  ];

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
                                child: Text(
                                  'Sort by Part Codes',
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
                                child: Text('Sort by Name'),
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
                    itemCount: miscPartTypes.length,
                    itemBuilder: (BuildContext context, int index1) {
                      return Column(
                        children: <Widget>[
                          ElevatedButton(
                            child: Container(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              width: deviceWidth - 10,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  miscPartTypes[index1].keys.first.toString() +
                                      ' : ' +
                                      miscPartTypes[index1]
                                          .values
                                          .first
                                          .toString(),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            onPressed: () {
                              var selectedPart =
                                  miscPartTypes[index1].keys.first.toString();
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
