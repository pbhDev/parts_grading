import 'package:parts_grading/models/mechanicalPart.dart';

class GradeMCH {
  MechanicalPart newMecPart = MechanicalPart();

  GradeMCH(this.newMecPart);

  String get gradePart {
    if (((newMecPart.mileage! < 60000) ||
        (newMecPart.mileage! >= 60000 &&
                ((newMecPart.mileage! /
                        (DateTime.now().year.toInt() - newMecPart.year!)) <
                    15000)) &&
            newMecPart.mileage! < 200000)) {
      //         “A” parts have less than 60,000 total miles, or if
      // over 60,000 miles, must be less than 15,000
      // miles per model year of age.

      newMecPart.grade = 'A';
      if (newMecPart.mileage! < 60000) {
        newMecPart.reasonForGrade = 'mileage <= 60,000';
      } else {
        newMecPart.reasonForGrade = '<= 15,000/year for ' +
            (DateTime.now().year.toInt() - newMecPart.year!).toString() +
            'yrs';
      }
    } else if ((newMecPart.mileage! >= 60000 &&
        newMecPart.mileage! < 200000 &&
        (newMecPart.mileage! /
                (DateTime.now().year.toInt() - newMecPart.year!) >=
            15000))) {
      //         “B” parts have equal to or greater than 60,000
      // and less than 200,000 total miles on them and
      // have 15,000 miles or more per model year of
      // age. “B” parts must have less than 200,000 total
      // miles regardless of age.
      newMecPart.grade = 'B';
      newMecPart.reasonForGrade = '>= 15,000 mi/yr for ' +
          (DateTime.now().year.toInt() - newMecPart.year!).toString() +
          'yrs';
    } else if (newMecPart.mileage! >= 200000) {
      //         “C” parts have equal to or greater than 200,000
      // total miles on them regardless of age.
      newMecPart.grade = 'C';
      newMecPart.reasonForGrade = ' mileage >= 200,000';
    }
    return newMecPart.grade;
  }

  int? get year => newMecPart.year;

  double? get mileage => newMecPart.mileage;

  String get reasonForGrade => newMecPart.reasonForGrade;
}
