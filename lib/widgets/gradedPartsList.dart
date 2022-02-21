import 'package:flutter/material.dart';
import 'package:parts_grading/gradeController/gradeMCH.dart';

class GradedPartsList extends StatelessWidget {
final List<GradeMCH> gradedParts;

GradedPartsList(this.gradedParts);

  @override
  Widget build(BuildContext context) {
     return Container();
    //Container(
    //   height: 400,
    //     child: ListView.builder(
    //       itemBuilder: (ctx, index) {
    //         return Card(
    //           child: Row(
    //             children: <Widget>[
    //               Container(
    //                 margin: EdgeInsets.symmetric(vertical: 10, horizontal: 50),
    //                 decoration: BoxDecoration(
    //                   border: Border.all(color: Colors.black, width: 2),
    //                 ),
    //                 padding: EdgeInsets.all(10),
    //                 child: Text(
    //                   gradedParts[index].gradePart, //grade A, B or C
    //                   style: TextStyle(
    //                     fontWeight: FontWeight.bold,
    //                     fontSize: 20,
    //                     color: Colors.green,
    //                   ),
    //                 ),
    //               ),
    //               Column(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 children: <Widget>[
    //                   Container(
    //                       child: Text(
    //                     gradedParts[index].year.toString() + ',  ' +
    //                         gradedParts[index].mileage.toString() + ' miles', //year model
    //                     style: TextStyle(
    //                       fontWeight: FontWeight.normal,
    //                       fontSize: 16,
    //                       color: Colors.black,
    //                     ),
    //                   )),
    //                   Container(
    //                       child: Text(
    //                     gradedParts[index].reasonForGrade, //reason for grade
    //                     style: TextStyle(
    //                       fontWeight: FontWeight.normal,
    //                       fontSize: 16,
    //                       color: Colors.grey,
    //                     ),
    //                   )),
    //                 ],
    //               )
    //             ],
    //           ),
    //         );
    //       },
    //       itemCount: gradedParts.length,
    //     )
    // );
  }
}