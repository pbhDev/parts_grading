class MiscPart {
  String? partName;

  String? partCode;
  String _grade ='';
  String _damageDescription = "";
  String _damageCode = "";

  String get grade => _grade;

  set grade(String value) {
    _grade = value;
  }

  MiscPart({this.partCode, this.partName});

  String get damageDescription => _damageDescription;

  String get damageCode => _damageCode;

  set damageCode(String value) {
    _damageCode = value;
  }

  set damageDescription(String value) {
    _damageDescription = value;
  }
}
