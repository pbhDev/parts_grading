import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:parts_grading/gradeController/gradeMCH.dart';
import 'package:parts_grading/widgets/gradedPartsList.dart';
import 'package:parts_grading/widgets/newPartDialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Mechanical extends StatefulWidget {
  @override
  _MechanicalState createState() => _MechanicalState();
}

class _MechanicalState extends State<Mechanical> {
//  List<GradeMCH> newGradedList = [
//    GradeMCH(mileage: 53000, year: 2015),
//    GradeMCH(year: 2003, mileage: 93000),
//    GradeMCH(mileage: 53000, year: 2015),
//    GradeMCH(year: 2003, mileage: 93000),
//    GradeMCH(mileage: 53000, year: 2015),
//    GradeMCH(year: 2003, mileage: 93000),
//    GradeMCH(mileage: 53000, year: 2015),
//    GradeMCH(year: 2003, mileage: 93000),
//    GradeMCH(mileage: 53000, year: 2015),
//    GradeMCH(year: 2003, mileage: 93008),
//  ];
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
    final newPart = GradeMCH(year: xYear, mileage: xMileage);
    setState(() {
      newGradedList.add(newPart);
      //GradedPartsList(newGradedList);
    });
  }

  Future<void> _savePartsToSharedPrefs(
      List<String> listMileageString, List<String> listYearString) async {
    final prefs = await SharedPreferences.getInstance();
    //final numArticles = prefs.getInt('numArticles');
    prefs.setStringList("listMileage", listMileageString);
    prefs.setStringList("listYear", listYearString);

//        return listSettings;
//      }
  }

  Future<void> _getPartsFromSharedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    //final numArticles = prefs.getInt('numArticles');
    listMileageString = prefs.getStringList("listMileage") ?? [];
    listYearString = prefs.getStringList("listYear") ?? [];
//      if(listSettingsFromSharedPref==null){
//        return listSettings;
//      }
    if (listMileageString.isNotEmpty && listYearString.isNotEmpty) {
      // newGradedList =[];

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
      //_getNumArticlesFromSharedPrefs();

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
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                // NewPartDialog(_addGradedPartToList),

                Flexible(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(
                          width: deviceWidth / 2,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                const Flexible(
                                  flex: 1,
                                  child: Text('Year'),
                                ),
                                Flexible(
                                  flex: 1,
                                  child: SizedBox(
                                    width: (deviceWidth / 3),
                                    child: DropdownButton<String>(
                                      value: dropdownValue,
                                      icon: Icon(Icons.arrow_downward),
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
                                ),
                              ]),
                        ),
                        SizedBox(
                          width: deviceWidth / 2,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Flexible(
                                flex: 1,
                                child: Container(
                                  child: const Text('Mileage'),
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
                                    //decoration: InputDecoration(labelText: 'Click'),

                                    controller: mileageController,
                                    // onChanged: (String val) => amountInput = val,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          //color: Colors.blue,
                          style: TextButton.styleFrom(primary: Colors.blue),
                          child: const Text("Grade"),
                          onPressed: () {
                            runGrade('void');
                          },
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: TextButton(
                            //color: Colors.blue,
                            style: TextButton.styleFrom(primary: Colors.blue),
                            child: const Text(
                              "Reset List",
                              style: TextStyle(
                                color: Colors.lightGreen,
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
                      ],
                    ),
                  ),
                ),

                //GradedPartsList(newGradedList),

                Flexible(
                    flex: 2,
                    //height: 400,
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
                                        newGradedList[index]
                                            .mileage
                                            .toString() +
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
