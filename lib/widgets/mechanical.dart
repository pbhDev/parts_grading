import 'package:flutter/material.dart';
import 'package:parts_grading/Controllers/gradeMCH.dart';
import 'package:parts_grading/Controllers/launchURL.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/mechanicalPart.dart';

class Mechanical extends StatefulWidget {
  const Mechanical({Key? key}) : super(key: key);

  @override
  _MechanicalState createState() => _MechanicalState();
}

class _MechanicalState extends State<Mechanical> {
  List<GradeMCH> newGradedList = [];
  List<double> newGradedListMileage = [];
  List<int> newGradedListYear = [];
  List<String> listMileageString = [];
  List<String> listYearString = [];
  bool resetList = false;
  final yearController = TextEditingController();

  final mileageController = TextEditingController();

  String dropdownValue = DateTime.now().year.toString();
  var listYear = List<String>.generate(
      DateTime.now().year - 1921, (i) => (1921 + i + 1).toString());

  void _addGradedPartToList(double xMileage, int xYear) {
    //this returns a graded part
    final newPart = GradeMCH(MechanicalPart(year: xYear, mileage: xMileage));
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

  BuildContext? contextGlobal;
  var numGradedParts = 0;
  ScrollController? _scrollController;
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
      _scrollController!.animateTo(
        600.0,
        curve: Curves.easeOut,
        duration: const Duration(milliseconds: 200),
      );
    });

    //Dismiss focus the right way!
    FocusScopeNode currentFocus = FocusScope.of(contextGlobal!);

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
        appBar: AppBar(
          title: const Text('Mechanical Parts'),
        ),
        resizeToAvoidBottomInset: false,
        body: Builder(
          builder: (BuildContext context) {
            return Flex(
              direction: orientation == Orientation.portrait
                  ? Axis.vertical
                  : Axis.horizontal,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                SizedBox(
                  width: orientation == Orientation.portrait
                      ? deviceWidth
                      : deviceWidth / 2,
                  height: orientation == Orientation.portrait
                      ? (deviceHeight - AppBar().preferredSize.height) * 0.50
                      : (deviceHeight - AppBar().preferredSize.height),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    padding: const EdgeInsets.fromLTRB(32, 4, 8, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Flexible(
                          flex: 1,
                          //width: deviceWidth / 2,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: <Widget>[
                                SizedBox(
                                  width: 150,
                                  child: DropdownButton<String>(
                                    value: dropdownValue,
                                    icon: const Icon(Icons.arrow_downward),
                                    iconSize: 24,
                                    elevation: 8,
                                    style: const TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    underline: Container(
                                      height: 1,
                                      color: Colors.deepPurpleAccent,
                                    ),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        dropdownValue = newValue!;
                                      });
                                    },
                                    items: [...listYear.reversed] //create
                                        .map<DropdownMenuItem<String>>(
                                            (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(
                                          value,
                                          style: const TextStyle(
                                            color: Colors.deepPurple,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                const Text('Year'),
                              ]),
                        ),
                        Flexible(
                          flex: 1,
                          //width: deviceWidth / 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: <Widget>[
                              SizedBox(
                                width: 150,
                                child: TextField(
                                  onSubmitted: runGrade,
                                  maxLength: 7,
                                  keyboardType: TextInputType.number,
                                  controller: mileageController,
                                ),
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              const Text('Mileage'),
                            ],
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 40),
                            child: TextButton(
                              //color: Colors.blue,
                              style:
                                  TextButton.styleFrom(primary: Colors.green),
                              child: const Text("Grade"),
                              onPressed: () {
                                runGrade('void');
                              },
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 40),
                            child: Align(
                              alignment: Alignment.bottomRight,
                              child: TextButton(
                                //color: Colors.blue,
                                style:
                                    TextButton.styleFrom(primary: Colors.blue),
                                child: const Text(
                                  "Reset List",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                onPressed: () {
                                  listMileageString.clear();
                                  listYearString.clear();
                                  newGradedList.clear();
                                  _savePartsToSharedPrefs(
                                      listMileageString, listYearString);
                                  setState(() {
                                    resetList = !resetList;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 40),
                            child: const Align(
                              alignment: Alignment.bottomCenter,
                              child: LaunchMyURL(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                    child: ListView.builder(
                  key: ValueKey<bool>(resetList),
                  reverse: true,
                  controller: _scrollController,
                  itemBuilder: (ctx, index) {
                    return Card(
                      //item in the list
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            // box containing the new grade
                            margin: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black, width: 2),
                            ),
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              newGradedList[index].gradePart, //grade A, B or C
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: newGradedList[index].gradePart == 'A'
                                    ? Colors.green
                                    : (newGradedList[index].gradePart == 'B'
                                        ? Colors.lightGreen
                                        : Colors.amber),
                              ),
                            ),
                          ),
                          Column(
                            //align vertically, details about the grade
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                newGradedList[index].year.toString() +
                                    ',  ' +
                                    newGradedList[index].mileage.toString() +
                                    ' miles', //year model
                                style: const TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                newGradedList[index]
                                    .reasonForGrade, //reason for grade
                                style: const TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 16,
                                  color: Colors.grey,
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
