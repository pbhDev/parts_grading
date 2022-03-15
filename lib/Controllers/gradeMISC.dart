import '../models/partsAll.dart';

class GradeMISC {
  GradeMISC();
  static var miscParts = PartsAll.miscPartsList;

  bool _valueSelected = false;
  String _picked = 'N/A';
  int _trueOrFlase = -1;

  bool get valueSelected => _valueSelected;

  set valueSelected(bool value) {
    _valueSelected = value;
  } // true=1, false =0, n/a = -1

  String _grade = "N/A";
  var _listQuestions = [];
  String _question = "";
  int _lengthListQuestions = 0;
  var _typeOfQuestions = "";
  var _answers = [0, 0, 0, 0];
  int _indexQ = 0;
  int _counter = 0;

  String airbagGrading() {
    return 'Airbag grading NOT available at this time';
  }

  String glassGrading() {
    String? grade = "";

    return grade;
  }

  var glassQuestions = [
    {
      'YES or NO : The  glass is not cloudy,' +
          ' pitted, broken, cracked, or scratched, all included electronics are functional' +
          'and all permanently attached mounting hardware is intact and undamaged?': 'Yes'
    },
    {
      'YES or NO : The glass is not broken or cracked, but may contain imperfections?':
          'Yes'
    },
  ];
  var wheelQuestions = [];
  String lightsGrading() {
    String? grade = "";
    return grade;
  }

  var lightsQuestions = [
    {
      'YES or NO : The light is not cloudy, not pitted, not broken, not cracked or scratched, and  all seals and tabs are intact(undamaged)?':
          'Yes'
    },
    {
      'YES or NO : The light contains only has cosmetic imperfections, it is not cloudy, pitted, broken, cracked or scratched, all seals and tabs are intact(undamaged) ?':
          'Yes'
    },
    {'Is the light functional?': 'Yes'}
  ];

  String mirrorsGrading() {
    String? grade = "";
    return grade;
  }

  var mirrorsQuestions = [
    {
      'Are all these conditions met: the glass is not cloudy, pitted, broken, cracked or Scratched, ' +
              'all included electronics, mechanical components are functional,' +
              ' all permanently attached mounting hardware are intact and undamaged?':
          'Yes'
    },
    {
      'Does the mirror meet all the previous requirements but has scratches on painted surface only':
          'Yes'
    },
    {'Is the mirror functional?': 'Yes'}
  ];

  String cosmeticPartsGrading() {
    String? grade = "";
    return grade;
  }

  var cosmeticPartsQuestions = [
    {'Is the part clean, undamaged without any visual imperfection': 'Yes'},
    {
      ' Is the part structurally undamaged but may contain minor imperfections.':
          'Yes'
    },
    {'is the part functional?': 'Yes'},
  ];

  String seatsGrading() {
    String? grade = "";
    return grade;
  }

  var seatsQuestions = [
    {'is the seat clean and undamaged with no visual imperfection ?': 'Yes'},
    {
      'Is the seat structurally undamaged but contains minor imperfections':
          'Yes'
    },
    {'is the seat functional?': 'Yes'},
  ];

  String wheelGrading() {
    String? grade = "";
    return grade;
  }

  void questionSelector(String partCode) {
    if (partCode == '270' ||
        partCode == '275' ||
        partCode == '277' ||
        partCode == '278' ||
        partCode == '279' ||
        partCode == '280' ||
        partCode == '284' ||
        partCode == '288') {
      listQuestions = glassQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'glassQ';
    }

    if (partCode == '114' ||
        partCode == '116' ||
        partCode == '166' ||
        partCode == '168' ||
        partCode == '176' ||
        partCode == '630') {
      listQuestions = lightsQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'lightsQ';
    }
    if (partCode == '128') {
      listQuestions = mirrorsQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'mirrorQ';
    }
    if (partCode == '560' || partCode == '570') {
      listQuestions = wheelQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'wheelQ';
    }
    if (partCode == '251') {
      listQuestions = cosmeticPartsQuestions;
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'cosmeticQ';
    }
    if (partCode == '253') {
      listQuestions = [
        {'No Airbag grading at this time': 'No'}
      ];
      lengthListQuestions = listQuestions.length;
      typeOfQuestions = 'AirbagQ';
    }
  }

  void gradingParts() {
    switch (typeOfQuestions) {
      case 'glassQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
            //indexQ = listQuestions.length-1;
          } else if (answers[0] == 0 && (answers[1] == 1)) {
            grade = 'Grade C';
          } else {
            grade =
                "Warning: The part is not functional. Check the ARA Grading Manual";
          }
        }
        break;

      case 'lightsQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
            print(grade);
          } else if (answers[1] == 1) {
            grade = 'Grade B';
          } else if (answers[2] == 1) {
            grade = 'Grade C';
          } else {
            grade =
                'Warning: The part is not functional. Check the ARA Grading Manual';
          }
        }
        break;

      case 'mirrorQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
          } else if (answers[0] == 0 && answers[1] == 1) {
            grade = 'Grade B';
          } else if ((answers[0] == 0 && answers[1] == 0 && answers[2] == 1)) {
            grade = 'Grade C';
          } else {
            grade =
                'Warning: The part is not functional. Check the ARA Grading Manual';
          }
        }
        break;

      case 'cosmeticQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
          } else if (answers[1] == 1) {
            grade = 'Grade B';
          } else if ((answers[2] == 1)) {
            grade = 'Grade C';
          } else {
            grade =
                'Warning: The part is not functional. Check the ARA Grading Manual';
          }
        }
        break;

      case 'seatsQ':
        {
          if (answers[0] == 1) {
            grade = 'Grade A';
          } else if (answers[1] == 1) {
            grade = 'Grade B';
          } else if ((answers[2] == 1)) {
            grade = 'Grade C';
          } else {
            grade =
                'Warning: The part is not functional. Check the ARA Grading Manual';
          }
        }
        break;
      default:
        {}
        break;
    }
  }

  String get picked => _picked;

  set picked(String value) {
    _picked = value;
  }

  int get trueOrFlase => _trueOrFlase;

  set trueOrFlase(int value) {
    _trueOrFlase = value;
  }

  String get grade => _grade;

  set grade(String value) {
    _grade = value;
  }

  get listQuestions => _listQuestions;

  set listQuestions(value) {
    _listQuestions = value;
  }

  String get question => _question;

  set question(String value) {
    _question = value;
  }

  int get lengthListQuestions => _lengthListQuestions;

  set lengthListQuestions(int value) {
    _lengthListQuestions = value;
  }

  get typeOfQuestions => _typeOfQuestions;

  set typeOfQuestions(value) {
    _typeOfQuestions = value;
  }

  get answers => _answers;

  set answers(value) {
    _answers = value;
  }

  int get indexQ => _indexQ;

  set indexQ(int value) {
    _indexQ = value;
  }

  int get counter => _counter;

  set counter(int value) {
    _counter = value;
  }
}
