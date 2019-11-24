import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:parts_grading/widgets/autobody.dart';
import 'package:parts_grading/widgets/mechanical.dart';
import 'package:parts_grading/widgets/misc.dart';
import 'package:parts_grading/widgets/partcodes.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

//import './autobody.dart';
//import './mechanical.dart';
//import './misc.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyAppState(),
    );
  }
}

class MyAppState extends StatelessWidget {
  final myAppBar = AppBar(
    title: Text('PARTS GRADING'),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar,
      body: Container(
//        height: MediaQuery.of(context).size.height,
//        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.all(10.0),

        child: OrientationBuilder(
          builder: (context, orientation) {
            return GridView.count(
              crossAxisCount: orientation == Orientation.landscape ? 2 : 1,
              shrinkWrap: true,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: orientation == Orientation.landscape
                  ? MediaQuery.of(context).size.aspectRatio * 1.3
                  : MediaQuery.of(context).size.aspectRatio * 4.6,
              children: <Widget>[
                Container(
                  child: RaisedButton(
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
                ),
                Container(
                  child: RaisedButton(
                    color: Theme.of(context).accentColor,
                    splashColor: Colors.blueGrey,
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Autobody()));
                    },
                    child: Text('AUTOBODY PARTS'),
                  ),
                ),
                Container(
                  child: RaisedButton(
                    color: Colors.yellowAccent,
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Misc()));
                    },
                    child: Text('MISCELLANEOUS PARTS'),
                  ),
                ),
                Container(
                  child: RaisedButton(
                    color: Colors.amber,
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => PartCodes()));
                    },
                    child: Text('PART CODES'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
