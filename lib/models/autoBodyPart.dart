class AutoBodyPart {
  String? partCode;
  String? imagePath;
  String? partName;
  String grade = "";
  int creditCardUni = 0;
  var numberOfdamageLocations;
  String damageDescription = "";
  String damageCode = "";

  AutoBodyPart(
      {this.partCode,
      this.imagePath,
      this.numberOfdamageLocations,
      this.partName});
}
