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
    {'630': 'Headlamp Doo/Cover'},
    {'128': 'Side View Mirror'},
    {'560': 'Wheel'},
    {'570': 'Wheel Cover'},
  ];

  @override
  Widget build(BuildContext context) {
    var myAppBar = new AppBar(
      title: new Text('Miscellaneous Parts'),
    );
    var deviceHeight = MediaQuery.of(context).size.height;
    var deviceWidth = MediaQuery.of(context).size.width;

    return new Scaffold(
      appBar: myAppBar,
      body: Builder(builder: (BuildContext context) {
        return Container(
          child: Center(
            child: Container(
              padding: EdgeInsets.all(10.0),
              width: deviceWidth,
              height: deviceHeight,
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
                          width: deviceWidth,
                          child: Row(
                              //sorting Buttons
                              children: <Widget>[
                                Flexible(
                                  flex: 1,
                                  fit: FlexFit.tight,
                                  child: RaisedButton(
                                    color: Colors.yellowAccent,
                                    child: Container(
                                      height: (deviceHeight -
                                              myAppBar.preferredSize.height -
                                              106) /
                                          8,
                                      //width: 163.0,
                                      child: Center(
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
                                Flexible(
                                  flex: 1,
                                  fit: FlexFit.tight,
                                  child: RaisedButton(
                                    color: Colors.amberAccent,
                                    child: Container(
                                      height: (deviceHeight -
                                              myAppBar.preferredSize.height -
                                              106) /
                                          8,
                                      //width: 163.0,
                                      child: Center(
                                        child: Text('Sort by Name'),
                                      ),
                                    ),
                                    onPressed: () {
                                      miscPartTypes.sort((a, b) =>
                                          a.values.first.toString().compareTo(
                                              b.values.first.toString()));
                                      setState(() {});
                                    },
                                  ),
                                ),
                              ]),
                        ),
                        SizedBox(
                          width: deviceWidth,
                          height: deviceHeight -
                              myAppBar.preferredSize.height -
                              126,
                          //Displays list all parts
                          child: new ListView.builder(
                            itemCount: miscPartTypes.length,
                            itemBuilder: (BuildContext context, int index1) {
                              return new Column(
                                children: <Widget>[
                                  RaisedButton(
                                    child: Container(
                                      height: (deviceHeight -
                                              myAppBar.preferredSize.height -
                                              106) /
                                          8,
                                      width: deviceWidth - 10,
                                      child: Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          miscPartTypes[index1]
                                                  .keys
                                                  .first
                                                  .toString() +
                                              ' : ' +
                                              miscPartTypes[index1]
                                                  .values
                                                  .first
                                                  .toString(),
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    onPressed: () {
                                      var selectedPart = {
                                        miscPartTypes[index1]
                                                .keys
                                                .first
                                                .toString():
                                            miscPartTypes[index1]
                                                .values
                                                .first
                                                .toString()
                                      };
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => MiscPartGrading(
                                              selectedPart: selectedPart),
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
