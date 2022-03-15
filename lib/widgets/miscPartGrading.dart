import 'package:flutter/material.dart';
import 'dart:core';
import 'package:group_button/group_button.dart';
import '../Controllers/gradeMISC.dart';

class MiscPartGrading extends StatefulWidget {
  String? selectedPart = '';
  MiscPartGrading({Key? key, this.selectedPart}) : super(key: key);

  @override
  _MiscPartGradingState createState() => _MiscPartGradingState();
}

class _MiscPartGradingState extends State<MiscPartGrading> {
  static var gradeMiscPart = GradeMISC();

  @override
  Widget build(BuildContext context) {
    gradeMiscPart.questionSelector(
      widget.selectedPart!,
    );

    var myAppBar = AppBar(
      title: const Text('Miscellaneous Parts'),
    );
    var deviceHeight = MediaQuery.of(context).size.height;
    var deviceWidth = MediaQuery.of(context).size.width;
    var devicePixelRatio = MediaQuery.of(context).devicePixelRatio;

    myTextScale() {
      if (devicePixelRatio <= 1.7 && devicePixelRatio > 1.4) {
        devicePixelRatio = 2.4;
      }
      if (devicePixelRatio <= 1.4) {
        devicePixelRatio = 3.5;
      }
    }

    myTextScale();
    gradeMiscPart.picked = 'N/A';

    Color gradeColor() {
      Color? myColor;
      switch (gradeMiscPart.grade) {
        case 'Grade A':
          myColor = Colors.green;
          break;
        case 'Grade B':
          myColor = Colors.lightGreen;
          break;
        case 'Grade C':
          myColor = Colors.amber;
          break;
        default:
          myColor = Colors.red;
      }

      return myColor;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Miscellaneous Parts Grading'),
      ),
      body: Builder(builder: (BuildContext context) {
        var orientation = MediaQuery.of(context).orientation;
        return Container(
          padding: const EdgeInsets.all(10.0),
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
                      child: Center(
                        child: Text(
                          widget.selectedPart! +
                              ' : ' +
                              GradeMISC.miscParts[widget.selectedPart]!,
                          //widget.selectedPart!.values.first.toString(),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Column(
                      children: <Widget>[
                        Text(
                          gradeMiscPart
                              .listQuestions[gradeMiscPart.indexQ].keys.first
                              .toString(),
                          style: TextStyle(
                            fontSize: 6 * devicePixelRatio,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      key: ValueKey<int>(gradeMiscPart.counter),
                      child: GroupButton.radio(
                        direction: Axis.horizontal,
                        buttons: const ['YES', 'NO'],
                        onSelected: (i) => setState(() {
                          switch (i) {
                            case 0:
                              gradeMiscPart.picked = 'Yes';

                              break;
                            case 1:
                              gradeMiscPart.picked = 'No';
                              break;
                            default:
                              gradeMiscPart.picked = 'N/A';
                              break;
                          }
                          gradeMiscPart.grade = 'N/A';
                          if (gradeMiscPart.picked ==
                              gradeMiscPart.listQuestions[gradeMiscPart.indexQ]
                                  .values.first
                                  .toString()) {
                            gradeMiscPart.trueOrFlase++;
                            gradeMiscPart.answers[gradeMiscPart.indexQ] = 1;
                          } else {
                            gradeMiscPart.answers[gradeMiscPart.indexQ] = 0;
                          }

                          if (gradeMiscPart.picked == 'N/A') {}
                        }),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      height:
                          (deviceHeight - myAppBar.preferredSize.height - 106) /
                              8,
                      width: deviceWidth / (1 / 3),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          ElevatedButton(
                            //color: Colors.amberAccent,
                            style: TextButton.styleFrom(
                                primary: Colors.yellowAccent),
                            child: SizedBox(
                              height: 30.0,
                              width: (deviceWidth / (1 / 3)) / 14,
                              child: const Center(
                                child: FittedBox(
                                  child: Text(
                                    'PREVIOUS',
                                  ),
                                ),
                              ),
                            ),
                            onPressed: () {
                              if (gradeMiscPart.indexQ > 0) {
                                gradeMiscPart.indexQ--;
                                gradeMiscPart.answers[gradeMiscPart.indexQ] = 0;
                              }

                              setState(() {});
                            },
                          ),
                          ElevatedButton(
                            //color: Colors.yellowAccent,
                            style: TextButton.styleFrom(
                                primary: Colors.yellowAccent),
                            child: SizedBox(
                              height: 30.0,
                              width: (deviceWidth / (1 / 3)) / 14,
                              child: const Center(
                                  child: FittedBox(
                                child: Text(
                                  'NEXT',
                                ),
                              )),
                            ),
                            onPressed: () {
                              int currentIndex = gradeMiscPart.indexQ;
                              //if answer yields 0 in value and the list of
                              //question is not exhausted then move to next
                              if (gradeMiscPart.answers[gradeMiscPart.indexQ] ==
                                      0 &&
                                  gradeMiscPart.indexQ <
                                      gradeMiscPart.listQuestions.length - 1) {
                                // gradingParts(indexQ);
                                gradeMiscPart.indexQ++;
                                gradeMiscPart.picked = 'N/A';
                                gradeMiscPart.counter++;
                              }
                              if (currentIndex == gradeMiscPart.indexQ) {
                                //if button pressed doesn't update indexQ
                                // then issue the grade
                                gradeMiscPart.gradingParts();
                              }

                              setState(() {});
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
                  padding: const EdgeInsets.all(10.0),
                  child: Column(

                      //sorting Buttons
                      children: <Widget>[
                        SizedBox(
                          height: (deviceHeight -
                                  myAppBar.preferredSize.height -
                                  106) /
                              5,
                          width: deviceWidth / (1 / 3),
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              gradeMiscPart.grade,
                              style: TextStyle(
                                fontSize: 7 * devicePixelRatio,
                                fontWeight: FontWeight.bold,
                                color: gradeColor(),
                              ),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          // color: Colors.amber,
                          style: TextButton.styleFrom(primary: Colors.amber),
                          child: Container(
                            height: (deviceHeight -
                                    myAppBar.preferredSize.height -
                                    106) /
                                8,
                            width: deviceWidth / (1 / 3),
                            child: const Align(
                              alignment: Alignment.center,
                              child: Text('RESET'),
                            ),
                          ),
                          onPressed: () {
                            gradeMiscPart.indexQ = 0;
                            gradeMiscPart.picked = 'N/A';
                            gradeMiscPart.grade = 'N/A';
                            setState(() {
                              gradeMiscPart.counter++;
                            });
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
