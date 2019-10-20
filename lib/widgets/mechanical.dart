import 'package:flutter/material.dart';
import 'package:parts_grading/gradeController/gradeMCH.dart';
import 'package:parts_grading/widgets/gradedPartsList.dart';
import 'package:parts_grading/widgets/newPartDialog.dart';

class Mechanical extends StatefulWidget {
  @override
  _MechanicalState createState() => _MechanicalState();
}

class _MechanicalState extends State<Mechanical> {
  List<GradeMCH> newGradedList = [
    GradeMCH(mileage: 53000, year: 2015),
    GradeMCH(year: 2003, mileage: 93000),
  ];
  final yearController = TextEditingController();

  final mileageController = TextEditingController();

  void _addGradedPartToList(double xMileage, int xYear) {
    final newPart = GradeMCH(year: xYear, mileage: xMileage);
    setState(() {
      newGradedList.add(newPart);
      //GradedPartsList(newGradedList);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: new AppBar(
        title: new Text('Mechanical Parts'),
      ),
      body: Builder(
        builder: (BuildContext context) {
          return Column(
            children: <Widget>[
              // NewPartDialog(_addGradedPartToList),

              Card(
                child: Container(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      TextField(
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(labelText: 'Year'),
                        controller: yearController,
                        //onChanged: (String val) => amountInput = val,
                      ),
                      TextField(
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(labelText: 'Mileage'),
                        controller: mileageController,
                        // onChanged: (String val) => amountInput = val,
                      ),
                      FlatButton(
                        child: Text("Run"),
                        onPressed: () {
                          setState(() {
                            _addGradedPartToList(
                                double.parse(mileageController.text),
                                int.parse(yearController.text));
                          });
                          //get the grade
                        },
                      ),
                    ],
                  ),
                ),
              ),

              //GradedPartsList(newGradedList),

              Container(
                  height: 400,
                  child: ListView.builder(
                    itemBuilder: (ctx, index) {
                      return Card(
                        child: Row(
                          children: <Widget>[
                            Container(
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
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                    child: Text(
                                  newGradedList[index].year.toString() +
                                      ',  ' +
                                      newGradedList[index].mileage.toString() +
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
    );
  }
}
