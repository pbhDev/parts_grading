import 'package:flutter/material.dart';
import 'package:parts_grading/widgets/miscPartGrading.dart';

class Misc extends StatefulWidget {
  @override
  _MiscState createState() => _MiscState();
}

class _MiscState extends State<Misc> {
  static var miscPartTypes = [
    {'253': 'Airbaag'},
    {'251': 'Dash Panel'},
    {'270': 'Windshield Glass'},
    {'275': 'Back Glass'},
    {'277': 'Door Glass, Front'},
    {'278': 'Door Glass, Rear'},
    {'279': 'Door Vent Glass, Rear'},
    {'280': 'Door Vent Glass, Front'},
    {'284': 'Quater Glass'},
    {'288': 'Roof Glass'},
    {'114': 'Headlamp Assembly'},
    {'116': 'Front Lamp'},
    {'166': 'Tail Lamp'},
    {'168': 'Side Marker Lamps, Rear'},
    {'176': 'High Mounted Stop Lamp'},
    {'630': 'Headlanp Doo/Cover'},
    {'128': 'Side View Mirror'},
    {'560': 'Wheel'},
    {'570': 'Wheel Cover'},
  ];

  

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      appBar: new AppBar(
        title: new Text('Miscelleneous Parts'),
      ),
      body: Builder(builder: (BuildContext context) {
        return Container(
          child: Center(
            child: Container(
              width: 400,
              height: 400,
              child: Column(
                children: <Widget>[
                  Container(
                    child: Column(
                        //search box
                        ),
                  ),
                  Container(
                    // height: 36.0,
                    // width: 400.0,
                    child: Column(
                      //list parts
                      children: <Widget>[
                        Container(
                          child: Row(
                              //sorting Buttons
                              children: <Widget>[
                                RaisedButton(
                                  color: Colors.amberAccent,
                                  child: Container(
                                    height: 30.0,
                                    width: 163.0,
                                    child: Text(
                                      'Sort by Part Codes',
                                    ),
                                  ),
                                  onPressed: () {
                                    miscPartTypes.sort((a, b) => a.keys.first
                                        .toString()
                                        .compareTo(b.keys.first.toString()));
                                    setState(() {});
                                  },
                                ),
                                RaisedButton(
                                  color: Colors.amber,
                                  child: Container(
                                    height: 30.0,
                                    width: 163.0,
                                    child: Text('Sort by Name'),
                                  ),
                                  onPressed: () {
                                    miscPartTypes.sort((a, b) => a.values.first
                                        .toString()
                                        .compareTo(b.values.first.toString()));
                                    setState(() {});
                                  },
                                ),
                              ]),
                        ),
                        SizedBox(
                          height: 300,
                          width: 400,
                          //Displays list all parts
                          child: new ListView.builder(
                            itemCount: miscPartTypes.length,
                            itemBuilder: (BuildContext context, int index) {
                              return new Column(
                                children: <Widget>[
                                  RaisedButton(
                                    child: Container(
                                      height: 15.0,
                                      width: 400.0,
                                      child: Text(
                                        miscPartTypes[index]
                                                .keys
                                                .first
                                                .toString() +
                                            ' : ' +
                                            miscPartTypes[index]
                                                .values
                                                .first
                                                .toString(),
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => MiscPartGrading(indexOfSelectedPart:index),
                                        ),
                                      );
                                    },
                                  ),
                                  new Divider(height: 4.0),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
