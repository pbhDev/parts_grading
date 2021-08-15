import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parts_grading/gradeController/gradeMCH.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Mechanical extends StatefulWidget {
  @override
  _MechanicalState createState() => _MechanicalState();
}

class _MechanicalState extends State<Mechanical> {
  List<GradeMCH> newGradedList = [];

  List<double> newGradedListMileage = [];
  List<int> newGradedListYear = [];
  List<String> listMileageString = [];
  List<String> listYearString = [];
  final yearController = TextEditingController();

  final mileageController = TextEditingController();

  String dropdownValue = "2020";
  var listYear =
      new List<String>.generate(99, (i) => (1921 + i + 1).toString());

  void _addGradedPartToList(double xMileage, int xYear) {
    final newPart = GradeMCH(year: xYear, mileage: xMileage);
    setState(() {
      newGradedList.add(newPart);
    });
  }

  Future<void> _savePartsToSharedPrefs(
      List<String> listMileageString, List<String> listYearString) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList("listMileage", listMileageString);
    prefs.setStringList("listYear", listYearString);
  }

  Future<void> _getPartsFromSharedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    listMileageString = prefs.getStringList("listMileage") ?? [];
    listYearString = prefs.getStringList("listYear") ?? [];

    if (listMileageString.isNotEmpty && listYearString.isNotEmpty) {
      for (int i = 0; i < listMileageString.length; i++) {
        _addGradedPartToList(
            double.parse(listMileageString[i]), int.parse(listYearString[i]));
      }
    }
  }

  BuildContext contextGlobal;
  var numGradedParts;
  ScrollController _scrollController;

  void runGrade(
    String uselessString,
  ) {
    setState(() {
      newGradedListMileage.add(double.parse(mileageController.text));
      newGradedListYear.add(int.parse(dropdownValue));
      listMileageString.add(mileageController.text.toString());
      listYearString.add(dropdownValue.toString());
      _savePartsToSharedPrefs(listMileageString, listYearString);

      _addGradedPartToList(
          double.parse(mileageController.text), int.parse(dropdownValue));
      _scrollController.animateTo(
        600.0,
        curve: Curves.easeOut,
        duration: const Duration(milliseconds: 200),
      );
    });

    //Dismiss focus the right way!
    FocusScopeNode currentFocus = FocusScope.of(contextGlobal);

    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }

    //get the grade
  }

  @override
  void initState() {
    super.initState();
    _getPartsFromSharedPrefs();
  }

  @override
  Widget build(BuildContext context) {
    var deviceHeight = MediaQuery.of(context).size.height;
    var deviceWidth = MediaQuery.of(context).size.width;
    var orientation = MediaQuery.of(context).orientation;
    _scrollController = ScrollController(
      initialScrollOffset: (deviceHeight - 20),
    );
    contextGlobal = context;
    return GestureDetector(
      onTap: () {
        //Dismiss focus the right way!
        FocusScopeNode currentFocus = FocusScope.of(context);

        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: Scaffold(
        appBar: new AppBar(
          title: new Text('Mechanical Parts'),
        ),
        resizeToAvoidBottomInset: false,
        body: Builder(
          builder: (BuildContext context) {
            return Flex(
              direction: orientation == Orientation.portrait
                  ? Axis.vertical
                  : Axis.horizontal,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Flexible(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    padding: EdgeInsets.fromLTRB(8, 4, 8, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          width: deviceWidth / 2,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Flexible(
                                  flex: 1,
                                  child: Container(
                                    child: Text('Year'),
                                  ),
                                ),
                                Flexible(
                                  flex: 1,
                                  child: Container(
                                    width: (deviceWidth / 3),
                                    child: DropdownButton<String>(
                                      value: dropdownValue,
                                      icon: Icon(Icons.arrow_downward),
                                      iconSize: 24,
                                      elevation: 8,
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                      underline: Container(
                                        height: 1,
                                        color: Colors.deepPurpleAccent,
                                      ),
                                      onChanged: (String newValue) {
                                        setState(() {
                                          dropdownValue = newValue;
                                        });
                                      },
                                      items: [...listYear.reversed]
                                          .map<DropdownMenuItem<String>>(
                                              (String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(
                                            value,
                                            style: TextStyle(
                                              color: Colors.deepPurple,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                              ]),
                        ),
                        Container(
                          width: deviceWidth / 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Flexible(
                                flex: 1,
                                child: Container(
                                  child: Text('Mileage'),
                                ),
                              ),
                              Flexible(
                                flex: 1,
                                child: Container(
                                  width: (deviceWidth / 3),
                                  child: TextField(
                                    onSubmitted: runGrade,
                                    maxLength: 7,
                                    keyboardType: TextInputType.number,
                                    controller: mileageController,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        FlatButton(
                          color: Colors.blue,
                          child: Text("Grade"),
                          onPressed: () {
                            runGrade('void');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                    width: deviceWidth / 2,
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Flexible(
                            flex: 1,
                            child: Container(
                              child: Text('History'),
                            ),
                          )
                        ])),
                Flexible(
                    flex: 3,
                    //height: 400,
                    child: ListView.builder(
                      reverse: true,
                      controller: _scrollController,
                      itemBuilder: (ctx, index) {
                        return Card(
                          //item in the list
                          child: Row(
                            children: <Widget>[
                              Container(
                                // box containing the new grade
                                margin: EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 50),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: Colors.black, width: 2),
                                ),
                                padding: EdgeInsets.all(10),
                                child: Text(
                                  newGradedList[index]
                                      .gradePart, //grade A, B or C
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    color: newGradedList[index].gradePart == 'A'
                                        ? Colors.green
                                        : (newGradedList[index].gradePart == 'B'
                                            ? Colors.yellow
                                            : Colors.red),
                                  ),
                                ),
                              ),
                              Column(
                                //align vertically, details about the grade
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Container(
                                      child: Text(
                                    newGradedList[index].year.toString() +
                                        ',  ' +
                                        newGradedList[index]
                                            .mileage
                                            .toString() +
                                        ' miles', //year model
                                    style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                  )),
                                  Container(
                                    child: Text(
                                      newGradedList[index]
                                          .reasonForGrade, //reason for grade
                                      style: TextStyle(
                                        fontWeight: FontWeight.normal,
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      },
                      itemCount: newGradedList.length,
                    )),
              ],
            );
          },
        ),
      ),
    );
  }
}
