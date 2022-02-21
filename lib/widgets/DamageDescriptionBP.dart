import 'package:flutter/material.dart';
import 'gradedAutoBodyPart.dart';

class DamageDescriptionBP extends StatefulWidget {
  DamageDescriptionBP({Key? key, this.damageDescription}) : super(key: key);
  String? damageDescription = '';

  @override
  _DamageDescriptionBPState createState() => _DamageDescriptionBPState();
}

class _DamageDescriptionBPState extends State<DamageDescriptionBP> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: <Widget>[
            const Text('Damage Description: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                )),
            Text(widget.damageDescription!,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                )),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        ElevatedButton(
            onPressed: () {
              Navigator.pop(context, 0);
            },
            child: const Text('RESET'))
      ],
    );
  }
}
