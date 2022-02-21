import 'package:flutter/material.dart';
import 'autobodyFull.dart';
import 'gradedAutoBodyPart.dart';

class DamageTypeBP extends StatefulWidget {
  DamageTypeBP({Key? key, this.damageType, this.isVisible}) : super(key: key);
  String? damageType = '';
  bool? isVisible = false;
  @override
  _DamageTypeBPState createState() => _DamageTypeBPState();
}

class _DamageTypeBPState extends State<DamageTypeBP> {
  String dropdownValue = "*Not Specified";
  String initialOfChosenDamageType = "";

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Text('Damage Type:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            )),
        Container(
          width: 4,
        ),
        Container(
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
                      dropdownValue[0]; //first character of the string
                });
                //index = dropdownValue;
                //Navigator.pop(context, dropdownValue);
              },
              items: [
                'Burn',
                'Crease',
                'Dent',
                'Bent',
                'Finish',
                'Gouge',
                'Hail',
                'Rip_Crack',
                'Buckle',
                'Lip',
                'Parking Lot Dings',
                'Rust on Surface',
                'Scratch-Surface Only',
                'Paint Problem',
                '*Not Specified',
              ].map<DropdownMenuItem<String>>((String value) {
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
    );
  }
}
