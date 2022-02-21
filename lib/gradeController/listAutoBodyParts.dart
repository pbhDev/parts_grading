import 'package:parts_grading/gradeController/gradeBDY.dart';

class ListAutoBodayParts {
  List<GradeBDY> listParts = [
    GradeBDY(
        partCode: '100',
        imagePath: 'assets/images/front_clip.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Front Clip'),
    GradeBDY(
        partCode: '109',
        imagePath: 'assets/images/' + 'radiator_support_cut' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Radiator Support/Cut'),
    GradeBDY(
        partCode: '1041',
        imagePath: 'assets/images/' + 'grille1' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Grille 1'),
    GradeBDY(
        partCode: '1042',
        imagePath: 'assets/images/' + 'grille2' + '.png',
        numberOfdamageLocations: [3, 4, 7], // 3, 4 or 7
        partName: 'Grille 2'),
    GradeBDY(
        partCode: '105',
        imagePath: 'assets/images/' + 'front_bumper_header' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Front Bumper & Header'),
    GradeBDY(
        partCode: '190',
        imagePath: 'assets/images/' + 'rear_bumper_end_panel' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6],
        partName: 'Rear Bumper & End Panel'),
    GradeBDY(
        partCode: '117',
        imagePath: 'assets/images/' + 'hood' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Hood'),
    GradeBDY(
        partCode: '110',
        imagePath: 'assets/images/' + 'fender' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Fender'),
    GradeBDY(
        partCode: '120',
        imagePath: 'assets/images/' + 'front_door' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Front Door'),
    GradeBDY(
        partCode: '140',
        imagePath: 'assets/images/' + 'back_door' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Back Door'),
    GradeBDY(
        partCode: '140',
        imagePath: 'assets/images/' + 'rear_door' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Rear Door'),
    GradeBDY(
        partCode: '130',
        imagePath: 'assets/images/' + 'rear_split_door' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Rear Split Door'),
    GradeBDY(
        partCode: '1601',
        imagePath: 'assets/images/' + '2_dr_quarter' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: '2-Dr Quarter'),
    GradeBDY(
        partCode: '160',
        imagePath: 'assets/images/' + '4_dr_quarter' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: '4-Dr Quarter'),
    GradeBDY(
        partCode: '1602',
        imagePath: 'assets/images/' + 'suv_quarter_panel_2_dr' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'SUV Quarter Panel (2 Door)'),
    GradeBDY(
        partCode: '1603',
        imagePath: 'assets/images/' + 'suv_quarter_panel_4_dr' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'SUV Quarter Panel (4 Door)'),
    GradeBDY(
        partCode: '194',
        imagePath: 'assets/images/' + 'pickup_truck_bedside' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Pickup Truck Bedside'),
    GradeBDY(
        partCode: '155',
        imagePath: 'assets/images/' + 'pickup_truck_bed' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Pickup Truck Bed'),
    GradeBDY(
        partCode: '170',
        imagePath: 'assets/images/' + 'tailgate' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'tailgate 9'),
    GradeBDY(
        partCode: '152',
        imagePath: 'assets/images/' + 'roof' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'roof'),
    GradeBDY(
        partCode: '1701',
        imagePath: 'assets/images/' + 'deck_lid' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Deck Lid'),
    GradeBDY(
        partCode: '194',
        imagePath: 'assets/images/' + 'hatch' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Hatch'),
    GradeBDY(
        partCode: '1702',
        imagePath: 'assets/images/' + 'tailgate_2' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Tailgate 7'),
    GradeBDY(
        partCode: '251',
        imagePath: 'assets/images/' + 'dashboard' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Dashboard'),
    GradeBDY(
        partCode: '560',
        imagePath: 'assets/images/' + 'wheel_wheel_cover' + '.png',
        numberOfdamageLocations: [1, 2, 3, 4],
        partName: 'Wheel/Wheel Cover'),
  ];

  final imgFilesName = [
    'front_clip',
    'radiator_support_cut',
    'grille1',
    'grille2',
    'front_bumper_header',
    'rear_bumper_end_panel',
    'hood',
    'fender',
    'front_door',
    'back_door',
    'rear_door',
    'rear_split_door',
    '2_dr_quarter',
    '4_dr_quarter',
    'suv_quarter_panel_2_dr',
    'suv_quarter_panel_4_dr',
    'pickup_truck_bedside',
    'pickup_truck_bed',
    'tailgate',
    'roof',
    'deck_lid',
    'hatch',
    'tailgate_2',
    'dashboard',
    'wheel_wheel_cover'
  ];

  final damageType = [
    'Burn',
    'Crease',
    'Dent',
    'Bent',
    'Finish',
    'Gouge',
    'Hail',
    'Rip/Crack',
    'Buckle',
    'Lip',
    'Parking Lot Dings',
    'Rust on Surface',
    'Scratch-Surface Only',
    'Paint Problem',
    '*Not Specified',
  ];

  List<GradeBDY> get listAutoBDY {
    return listParts;
  }
}
