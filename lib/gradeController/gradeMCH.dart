class GradeMCH {
  double? mileage;
  int? year;
  String grade = "";
  String reasonForGrade = '';

  GradeMCH({this.mileage, this.year}) {
    grade = gradePart;
  }

  String get gradePart {
    if (((mileage! < 60000) ||
        (mileage! >= 60000 &&
                ((mileage! / (DateTime.now().year.toInt() - year!)) < 15000)) &&
            mileage! < 200000)) {
      //         “A” parts have less than 60,000 total miles, or if
      // over 60,000 miles, must be less than 15,000
      // miles per model year of age.

      grade = 'A';
      if (mileage! < 60000) {
        reasonForGrade = 'mileage <= 60,000';
      } else {
        reasonForGrade = '<= 15,000/year for ' +
            (DateTime.now().year.toInt() - year!).toString() +
            'yrs';
      }
    } else if ((mileage! >= 60000 &&
        mileage! < 200000 &&
        (mileage! / (DateTime.now().year.toInt() - year!) >= 15000))) {
      //         “B” parts have equal to or greater than 60,000
      // and less than 200,000 total miles on them and
      // have 15,000 miles or more per model year of
      // age. “B” parts must have less than 200,000 total
      // miles regardless of age.
      grade = 'B';
      reasonForGrade = '>= 15,000 mi/yr for ' +
          (DateTime.now().year.toInt() - year!).toString() +
          'yrs';
    } else if (mileage! >= 200000) {
      //         “C” parts have equal to or greater than 200,000
      // total miles on them regardless of age.
      grade = 'C';
      reasonForGrade = ' mileage >= 200,000';
    }
    return grade;
  }

  String get reason {
    grade = gradePart;
    return reasonForGrade;
  }
}
