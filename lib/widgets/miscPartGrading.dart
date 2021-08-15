import 'package:flutter/material.dart';
import 'package:grouped_buttons/grouped_buttons.dart';

class MiscPartGrading extends StatefulWidget {
  final Map selectedPart;

  MiscPartGrading({this.selectedPart});

  @override
  _MiscPartGradingState createState() => _MiscPartGradingState();
}

class _MiscPartGradingState extends State<MiscPartGrading> {
  static var miscPartTypes = [
    {'253': 'Airbag'},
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
    {'630': 'Headlamp Door/Cover'},
    {'128': 'Side View Mirror'},
    {'560': 'Wheel'},
    {'570': 'Wheel Cover'},
  ];

  String airbagGrading() {
    return 'Airbag grading NOT available';
  }

  String glassGrading() {
    String grade;

    return grade;
  }

  var glassQuestions = [
    {
      'Is this statement true: The  glass is not cloudy,' +
          ' pitted, broken, cracked, or scratched, all included electronics are functional' +
          'and all permanently attached mounting hardware is intact and undamaged?': 'Yes'
    },
    {
      'Is this statement true: The glass is not broken or cracked, but may contain imperfections?':
          'Yes'
    },
  ];

  String lightsGrading() {
    String grade;
    return grade;
  }

  var lightsQuestions = [
    {
      'Is this statement true: The light is not cloudy, not pitted, not broken, not cracked or scratched, and  all seals and tabs are intact(undamaged)?':
          'Yes'
    },
    {
      'Is this statement true: The light contains only has cosmetic imperfections, it is not cloudy, pitted, broken, cracked or scratched, all seals and tabs are intact(undamaged) ?':
          'Yes'
    },
    {'Is the light functional?': 'Yes'}
  ];

  String mirrorsGrading() {
    String grade;
    return grade;
  }

  var mirrorsQuestions = [
    {
      'Are all these conditions met: the glass is not cloudy, pitted, broken, cracked or Scratched, ' +
              'all included electronics, mechanical components are functional,' +
              ' all permanently attached mounting hardware are intact and undamaged?':
          'Yes'
    },
    {
      'Does the mirror meets all the previous requirements but has scratches on painted surface only':
          'Yes'
    },
    {'Is the mirror functional?': 'Yes'}
  ];

  String cosmeticPartsGrading() {
    String grade;
    return grade;
  }

  var cosmeticPartsQuestions = [
    {'Is the part clean, undamaged without any visual imperfection': 'Yes'},
    {
      ' Is the part structurally undamaged but may contain minor imperfections.':
          'Yes'
    },
    {'is the part functional?': 'Yes'},
  ];

  String seatsGrading() {
    String grade;
    return grade;
  }

  var seatsQuestions = [
    {'is the seat clean and undamage with no visual imperfection ?': 'Yes'},
    {
      'Is the seat structurally undamaged but contains minor imperfections':
          'Yes'
    },
    {'is the seat functional?': 'Yes'},
  ];

  String wheelGrading() {
    String grade;
    return grade;
  }

  var wheelQuestions = [];

  bool valueSelected = false;
  String _picked = 'N/A';
  int trueOrFlase = -1; // true=1, false =0, n/a = -1
  String grade = "N/A";
  var listQuestions;
  String question = "";
  int lengthListQuestions = 0;
  String typeOfQuestions = "";
  var answers = [0, 0, 0, 0];

  void questionSelector(String partCode) {
    if (partCode == '270' ||
        partCode == '275' ||
        partCode == '277' ||
        partCode == '278' ||
        partCode == '279' ||
        partCode == '280' ||
        partCode == '284' ||
        partCode == '288') {
      listQuestions = glassQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'glassQ';
    }

    if (partCode == '114' ||
        partCode == '116' ||
        partCode == '166' ||
        partCode == '168' ||
        partCode == '176' ||
        partCode == '630') {
      listQuestions = lightsQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'lightsQ';
    }
    if (partCode == '128') {
      listQuestions = mirrorsQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'mirrorQ';
    }
    if (partCode == '560' || partCode == '570') {
      listQuestions = wheelQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'wheelQ';
    }
    if (partCode == '251') {
      listQuestions = cosmeticPartsQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'cosmeticQ';
    }
    if (partCode == '253') {
      listQuestions = [
        {'No Airbag grading at this time': 'No'}
      ];
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'AirbagQ';
    }
  }

  int indexQ = 0;

  void gradingParts() {
    switch (typeOfQuestions) {
      case 'glassQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
            //indexQ = listQuestions.length-1;
          } else if (answers[0] == 0 && (answers[1] == 1)) {
            grade = 'Grade C';
          } else {
            grade = "Glass can't be graded. Check the ARA manual";
          }
        }
        break;

      case 'lightsQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
            print(grade);
          } else if (answers[1] == 1) {
            grade = 'Grade B';
          } else if (answers[2] == 1) {
            grade = 'Grade C';
          } else {
            grade = 'Warning: The lamp is not functional';
          }
        }
        break;

      case 'mirrorQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
          } else if (answers[0] == 0 && answers[1] == 1) {
            grade = 'Grade B';
          } else if ((answers[0] == 0 && answers[1] == 0 && answers[2] == 1)) {
            grade = 'Grade C';
          } else {
            grade = 'Warning: The glass is not functional';
          }
        }
        break;

      case 'cosmeticQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
          } else if (answers[1] == 1) {
            grade = 'Grade B';
          } else if ((answers[2] == 1)) {
            grade = 'Grade C';
          } else {
            grade = 'Warning: The part is not functional';
          }
        }
        break;

      case 'seatsQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
          } else if (answers[1] == 1) {
            grade = 'Grade B';
          } else if ((answers[2] == 1)) {
            grade = 'Grade C';
          } else {
            grade = 'Warning: The part is not functional';
          }
        }
        break;
      default:
        {}
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    questionSelector(
      widget.selectedPart.keys.first.toString(),
    );

    var myAppBar = new AppBar(
      title: new Text('Miscelleneous Parts'),
    );
    var deviceHeight = MediaQuery.of(context).size.height;
    var deviceWidth = MediaQuery.of(context).size.width;

    return new Scaffold(
      appBar: new AppBar(
        title: new Text('Miscellaneous Parts Grading'),
      ),
      body: Builder(builder: (BuildContext context) {
        var orientation = MediaQuery.of(context).orientation;
        return Container(
          padding: EdgeInsets.all(10.0),
          width: deviceWidth,
          height: deviceHeight,
          child: Flex(
            direction: orientation == Orientation.landscape
                ? Axis.horizontal
                : Axis.vertical,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                flex: 3,
                fit: FlexFit.tight,
                child: Column(
                  children: <Widget>[
                    Container(
                      height:
                          (deviceHeight - myAppBar.preferredSize.height - 106) /
                              7,
                      width: deviceWidth / (2 / 3),
                      color: Colors.black12,
                      //width: 380.0,
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          widget.selectedPart.keys.first.toString() +
                              ' : ' +
                              widget.selectedPart.values.first.toString(),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      child: Column(
                        children: <Widget>[
                          Text(
                            listQuestions[indexQ].keys.first.toString(),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    RadioButtonGroup(
                      padding: EdgeInsets.all(10.0),
                      orientation: GroupedButtonsOrientation.HORIZONTAL,
                      margin: const EdgeInsets.only(left: 12.0),
                      onSelected: (String selected) => setState(() {
                        _picked = selected;

                        if (_picked ==
                            listQuestions[indexQ].values.first.toString()) {
                          trueOrFlase++;
                          answers[indexQ] = 1;
                        } else {
                          answers[indexQ] = 0;
                        }

                        if (_picked == 'N/A') {}
                      }),
                      labels: <String>["Yes", "No", "N/A"],
                      activeColor: Colors.green,
                      labelStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.red),
                      picked: _picked,
                      itemBuilder: (Radio rb, Text txt, int i) {
                        return Column(
                          children: <Widget>[
                            // Icon(Icons.public),
                            txt,
                            rb,
                          ],
                        );
                      },
                    ),
                    Container(
                      child: Row(
                        children: <Widget>[
                          RaisedButton(
                            color: Colors.amberAccent,
                            child: Container(
                              height: 30.0,
                              width: 163.0,
                              child: Text(
                                'PREVIOUS',
                              ),
                            ),
                            onPressed: () {
                              if (indexQ > 0) {
                                indexQ--;
                                answers[indexQ] = 0;
                              }

                              setState(() {});
                            },
                          ),
                          RaisedButton(
                            color: Colors.yellowAccent,
                            child: Container(
                              height: 30.0,
                              width: 163.0,
                              child: Text(
                                'NEXT',
                              ),
                            ),
                            onPressed: () {
                              //gradingParts(indexQ);
                              if (_picked == 'No' &&
                                  indexQ < listQuestions.length - 1) {
                                // gradingParts(indexQ);
                                indexQ++;
                                _picked = 'N/A';
                                setState(() {});
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                flex: 2,
                fit: FlexFit.tight,
                child: Container(
                  padding: EdgeInsets.all(10.0),
                  child: Column(

                      //sorting Buttons
                      children: <Widget>[
                        RaisedButton(
                            color: Colors.amberAccent,
                            child: Container(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              width: deviceWidth / (1 / 3),
                              child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                  'Grade',
                                ),
                              ),
                            ),
                            onPressed: () {
                              gradingParts();
                              setState(() {});
                            }),
                        Container(
                          height: (deviceHeight -
                                  myAppBar.preferredSize.height -
                                  106) /
                              8,
                          width: deviceWidth / (1 / 3),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              grade,
                            ),
                          ),
                        ),
                        RaisedButton(
                          color: Colors.amber,
                          child: Container(
                            height: (deviceHeight -
                                    myAppBar.preferredSize.height -
                                    106) /
                                8,
                            width: deviceWidth / (1 / 3),
                            child: Align(
                              alignment: Alignment.center,
                              child: Text('Reset'),
                            ),
                          ),
                          onPressed: () {
                            indexQ = 0;
                            _picked = 'N/A';
                            grade = 'N/A';
                            setState(() {});
                          },
                        ),
                      ]),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
