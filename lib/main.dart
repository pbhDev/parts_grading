import 'package:flutter/material.dart';
import 'package:parts_grading/widgets/autobody.dart';
import 'package:parts_grading/widgets/mechanical.dart';
import 'package:parts_grading/widgets/misc.dart';
//import './autobody.dart';
//import './mechanical.dart';
//import './misc.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home:    MyAppState(),);
  }
}

class MyAppState extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
              title: Text('PARTS GRADING'),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  
                  RaisedButton(
                    color: Colors.green,
                    onPressed: () {
                      
                       
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Mechanical()));
                      
                    },
                    child: Text(
                      'MECHANICAL PARTS',
                    ),
                  ),
                  RaisedButton(
                    color: Theme.of(context).accentColor,
                    splashColor: Colors.blueGrey,
                    onPressed: () {
                    
                       
                         Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Autobody()));
                      
                    },
                    child: Text('AUTOBODY PARTS'),
                  ),
                  RaisedButton(
                    color: Colors.yellowAccent,
                    onPressed: () {
                     
                        
                         Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Misc()));
                     
                    },
                    child: Text('MISCELLANEOUS PARTS'),
                  ),
                ],
              ),
            ));
  }
}
