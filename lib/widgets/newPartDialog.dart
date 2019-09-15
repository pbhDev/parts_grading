import 'package:flutter/material.dart';

class NewPartDialog extends StatefulWidget {
  final Function gradingProcessor;
 
  //const NewPartDialog({Key key,this.gradingProcessor}): super(key:key);
  NewPartDialog(this.gradingProcessor);

  @override
  _NewPartDialogState createState() => _NewPartDialogState(gradingProcessor);
}

class _NewPartDialogState extends State<NewPartDialog> {

  
  _NewPartDialogState(gradingProcessor);
  final yearController = TextEditingController();

  final mileageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
     return Container();
     //Card(
    //   child: Container(
    //     padding: EdgeInsets.all(10),
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.end,
    //       children: <Widget>[
    //         TextField(
    //           keyboardType: TextInputType.number,
    //           decoration: InputDecoration(labelText: 'Year'),
    //           controller: yearController,
    //           //onChanged: (String val) => amountInput = val,
    //         ),
    //         TextField(
    //           keyboardType: TextInputType.number,
    //           decoration: InputDecoration(labelText: 'Mileage'),
    //           controller: mileageController,
    //           // onChanged: (String val) => amountInput = val,
    //         ),
    //         FlatButton(
    //           child: Text("Run"),
    //           onPressed: () {
    //             setState(() {
    //               widget.gradingProcessor(
    //                 mileage: double.parse(mileageController.text),
    //                 year: int.parse(yearController.text)
    //               );
    //             });
    //             //get the grade
    //           },
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
