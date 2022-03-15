class MechanicalPart {
  String _grade = "";
  String _reasonForGrade = '';

  String get grade => _grade;

  set grade(String value) {
    _grade = value;
  }

  String? partCode;
  String? partName;
  double? mileage;
  int? year;

  MechanicalPart({this.mileage, this.year, this.partCode, this.partName});

  String get reasonForGrade => _reasonForGrade;

  set reasonForGrade(String value) {
    _reasonForGrade = value;
  }
}
