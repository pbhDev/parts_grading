import 'package:flutter/material.dart';

class PartCodes extends StatefulWidget {
  @override
  _PartCodesState createState() => _PartCodesState();
}

class _PartCodesState extends State<PartCodes> {
  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      appBar: new AppBar( 
        title: new Text('AutoBody Parts'),
      ),
      body: Builder(builder: (BuildContext context) {
        return Container(
          child: Center(
            child: Text('Under Construction'),
          ),
        );
      }),
    );
  }
}
