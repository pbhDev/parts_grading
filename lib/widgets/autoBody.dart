import 'package:flutter/material.dart';
import 'package:parts_grading/models/autoBodyPart.dart';

import 'package:parts_grading/models/partsAll.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'autoBodyFull.dart';

class AutoBody extends StatefulWidget {
  const AutoBody({Key? key, this.selectedPartCode, this.index})
      : super(key: key);
  final String? selectedPartCode;
  final int? index;

  @override
  _AutoBodyState createState() => _AutoBodyState();
}

class _AutoBodyState extends State<AutoBody> {
  var unitController = TextEditingController();
  final locationController = TextEditingController();
  final itemController = ItemScrollController();

  @override
  void initState() {
    super.initState();

    if (widget.selectedPartCode == null) {
      WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
        scrollToSelectedPart('100');
      });
    } else {
      WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
        scrollToSelectedPart(widget.selectedPartCode!);
      });
    }
  }

  void scrollToSelectedPart(String selectedPart) {
    int _index = -1;
    for (int i = 0; i < listAutoBodyParts.length; i++) {
      if (listAutoBodyParts[i].partCode == selectedPart) {
        _index = i;
        break;
      }
    }
    if (_index != -1) {
      itemController.scrollTo(
          index: _index, duration: const Duration(milliseconds: 1000));
    } else {
      _index = 0; //show the first image if no match
      _mySnackBar(context);
    }
  }

  _mySnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        dismissDirection: DismissDirection.up,
        elevation: 10.0,
        backgroundColor: Colors.blueGrey,
        content: SizedBox(
          height: 75,
          child: FittedBox(
              child: Text(
            'No image for the chosen part',
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          )),
        )));
  }

  String currentImage = "";

  String selectedPartImagePath = "";
  int numberOfDamageLocations = 0;
  // int selectedDamageLocationNum = 0;
  //var listautoBodyParts = ListAutoBodayParts().listParts;

  String gradeBodyPart = '_';
  String damageDescription = '_';
  int creditCardUnit = 0;
  String selectedPartName = 'Click Here';
  String damageType = 'Click Here';

  var listAutoBodyParts = PartsAll().damageLocationImages;

  var listDamageType = PartsAll().listDamageType;
  AutoBodyPart? selectedPart;
  String chosenLocation = "?";
  String chosenPart = "?";
  String initialOfChosenDamageType = "";
  bool hideListView = false;
  String dropdownValue = "*Not Specified";
  double shrinkHeight = 0.0;

  void submitData(String val) {
    if (unitController.text == '') {
      //creditCardUnit = 0;
      setState(() {
        unitController.clear();
        gradeBodyPart = '';
        damageDescription = '';
      });
      return;
    } else {
      creditCardUnit = int.parse(unitController.text);
    }
    setState(() {
      if (dropdownValue != "*Not Specified" && chosenLocation != "?") {
        if (creditCardUnit >= 1) gradeBodyPart = 'A';
        if (creditCardUnit > 1 && creditCardUnit < 2) gradeBodyPart = 'B';
        if (creditCardUnit > 2) gradeBodyPart = 'C';
        // String damageLetter  = damageTypesNcodes.keys.firstWhere(
        //         (k) => damageTypesNcodes[k] == damageType,
        //         orElse: () => null) ;

        //selectedDamageLocationNum = int.parse(locationController.text);

        damageDescription = chosenLocation +
            initialOfChosenDamageType +
            creditCardUnit.toString();
      }
    });
  }

  //Open a new screen then return with data collected
  _navigateAndDisplaySelection(BuildContext context, int index) async {
    // Navigator.push returns a Future that completes after calling
    // Navigator.pop on the Selection Screen.
    var returnedText;

    try {
      returnedText = await Navigator.push(
        context,
        // Create the SelectionScreen in the next step.
        MaterialPageRoute(
            builder: (context) => AutoBodyFull(
                  selectedPart: selectedPart?.partName,
                  index: index,
                )),
      );
      if (returnedText == null) {
        chosenLocation = '?';
      } else {
        //if the return value if of type bool,
        // convert it to a string so the app won't crash
        chosenLocation = returnedText.toString();
      }
    } catch (error) {}
    dropdownValue = '*Not Specified';
    creditCardUnit = 0;
    unitController.clear();
    gradeBodyPart = '';
    damageDescription = '';

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var myAppBar = AppBar(
      title: const Text('AutoBody Parts'),
    );

    return Scaffold(
      appBar: myAppBar,
      resizeToAvoidBottomInset: false,
      body: Builder(builder: (BuildContext context) {
        var orientation = MediaQuery.of(context).orientation;

        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: Flex(
            direction: orientation == Orientation.landscape
                ? Axis.horizontal
                : Axis.vertical,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: <Widget>[
                      const FittedBox(
                        child: Text('Scroll then tap to choose',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.red,
                            )),
                      ),
                      const Divider(
                        height: 10.0,
                        color: Colors.blue,
                      ),
                      Expanded(
                        child: ScrollablePositionedList.builder(
                          itemScrollController: itemController,
                          itemCount: listAutoBodyParts.length,
                          //shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                FittedBox(
                                  fit: BoxFit.contain,
                                  child: ElevatedButton(
                                    child: FittedBox(
                                      fit: BoxFit.contain,
                                      child: Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            0, 8, 0, 8),
                                        child: Image.asset(
                                          listAutoBodyParts[index].imagePath!,
                                          fit: BoxFit.fill,
                                          height: 230,
                                          width: 250,
                                        ),
                                      ),
                                    ),
                                    onPressed: () {
                                      selectedPart = listAutoBodyParts[index];
                                      chosenPart = selectedPart!.partName!;
                                      _navigateAndDisplaySelection(
                                          context, index);
                                    },
                                  ),
                                ),
                                const Divider(
                                  height: 10.0,
                                  color: Colors.blue,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 260,
                height: 230,
                child: Column(
                  children: <Widget>[
                    Expanded(
                      flex: 1,
                      child: Flex(
                        direction: orientation == Orientation.portrait
                            ? Axis.horizontal
                            : Axis.vertical,
                        children: <Widget>[
                          Flexible(
                            flex: 1,
                            fit: FlexFit.loose,
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(0, 0, 8, 0),
                                child: FittedBox(
                                  child: Row(
                                    children: <Widget>[
                                      const Text('Location: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          )),
                                      const SizedBox(
                                        width: 4,
                                      ),
                                      Text(chosenLocation,
                                          style: const TextStyle(
                                            color: Colors.blue,
                                            fontSize: 15,
                                          )),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            flex: orientation == Orientation.portrait ? 2 : 1,
                            fit: FlexFit.tight,
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: FittedBox(
                                child: Row(
                                  children: <Widget>[
                                    const Text('Part: ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        )),
                                    const SizedBox(
                                      width: 4,
                                    ),
                                    Text(chosenPart,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                          fontSize: 15,
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: FittedBox(
                          child: Row(
                            children: <Widget>[
                              const Text('Damage Type:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  )),
                              Container(
                                width: 4,
                              ),
                              SizedBox(
                                //width: 170,
                                height: 40.0,
                                child: Center(
                                  child: DropdownButton<String>(
                                    value: dropdownValue,
                                    icon: const Icon(Icons.arrow_downward),
                                    iconSize: 24,
                                    elevation: 16,
                                    style: const TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                    underline: Container(
                                      height: 2,
                                      color: Colors.deepPurpleAccent,
                                    ),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        dropdownValue = newValue!;
                                        initialOfChosenDamageType =
                                            dropdownValue[0];
                                        creditCardUnit = 0;
                                        unitController =
                                            TextEditingController();
                                        gradeBodyPart = '';
                                        damageDescription = '';
                                        ''; //first character of the string
                                      });
                                    },
                                    items: listDamageType
                                        .map<DropdownMenuItem<String>>(
                                            (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(
                                          value,
                                          style: const TextStyle(
                                            color: Colors.deepPurple,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: FittedBox(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: <Widget>[
                                const Text('Damage Size: ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    )),
                                Container(
                                  width: 4,
                                ),
                                SizedBox(
                                  width: 40,
                                  child: TextField(
                                    controller: unitController,
                                    //onSubmitted: submitData,
                                    onTap: () {
                                      unitController.clear();
                                      gradeBodyPart = '';
                                      damageDescription = '';
                                    },
                                    onChanged: submitData,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      hintText: 'Click',
                                      hintStyle: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                                const FittedBox(
                                  child: Text('  (cc / hrs) units',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              const Text('Grade: ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  )),
                              Text(gradeBodyPart,
                                  style: TextStyle(
                                    color: (gradeBodyPart == 'A')
                                        ? Colors.green
                                        : (gradeBodyPart == 'B'
                                            ? Colors.lightGreen
                                            : Colors.amber),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  )),
                            ],
                          ),
                          const SizedBox(
                            height: 20.0,
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  const Text('Damage Description: ',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      )),
                                  Text(damageDescription,
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      )),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
