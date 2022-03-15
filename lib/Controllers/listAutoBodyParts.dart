import 'package:parts_grading/Controllers/gradeBDY.dart';

class ListAutoBodayParts {
  List<GradeBDY> listParts = [
    GradeBDY(
        partCode: '100',
        imagePath: 'assets/thumbnails/' + 'front_clip' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Front Clip'),
    GradeBDY(
        partCode: '109',
        imagePath: 'assets/thumbnails/' + 'radiator_support_cut' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Radiator Support/Cut'),
    GradeBDY(
        partCode: '1041',
        imagePath: 'assets/thumbnails/' + 'grille1' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Grille 1'),
    GradeBDY(
        partCode: '1042',
        imagePath: 'assets/thumbnails/' + 'grille2' + '_ic.png',
        numberOfdamageLocations: [3, 4, 7], // 3, 4 or 7
        partName: 'Grille 2'),
    GradeBDY(
        partCode: '105',
        imagePath: 'assets/thumbnails/' + 'front_bumper_header' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Front Bumper & Header'),
    GradeBDY(
        partCode: '190',
        imagePath: 'assets/thumbnails/' + 'rear_bumper_end_panel' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6],
        partName: 'Rear Bumper & End Panel'),
    GradeBDY(
        partCode: '117',
        imagePath: 'assets/thumbnails/' + 'hood' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Hood'),
    GradeBDY(
        partCode: '110',
        imagePath: 'assets/thumbnails/' + 'fender' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Fender'),
    GradeBDY(
        partCode: '120',
        imagePath: 'assets/thumbnails/' + 'front_door' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Front Door'),
    GradeBDY(
        partCode: '140',
        imagePath: 'assets/thumbnails/' + 'back_door' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Back Door'),
    GradeBDY(
        partCode: '1401',
        imagePath: 'assets/thumbnails/' + 'rear_door' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Rear Door'),
    GradeBDY(
        partCode: '130',
        imagePath: 'assets/thumbnails/' + 'rear_split_door' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'Rear Split Door'),
    GradeBDY(
        partCode: '1601',
        imagePath: 'assets/thumbnails/' + '2_dr_quarter' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: '2-Dr Quarter'),
    GradeBDY(
        partCode: '160',
        imagePath: 'assets/thumbnails/' + '4_dr_quarter' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: '4-Dr Quarter'),
    GradeBDY(
        partCode: '1602',
        imagePath: 'assets/thumbnails/' + 'suv_quarter_panel_2_dr' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'SUV Quarter Panel (2 Door)'),
    GradeBDY(
        partCode: '1603',
        imagePath: 'assets/thumbnails/' + 'suv_quarter_panel_4_dr' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8],
        partName: 'SUV Quarter Panel (4 Door)'),
    GradeBDY(
        partCode: '194',
        imagePath: 'assets/thumbnails/' + 'pickup_truck_bedside' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Pickup Truck Bedside'),
    GradeBDY(
        partCode: '155',
        imagePath: 'assets/thumbnails/' + 'pickup_truck_bed' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Pickup Truck Bed'),
    GradeBDY(
        partCode: '170',
        imagePath: 'assets/thumbnails/' + 'tailgate' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'tailgate 9'),
    GradeBDY(
        partCode: '152',
        imagePath: 'assets/thumbnails/' + 'roof' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'roof'),
    GradeBDY(
        partCode: '1701',
        imagePath: 'assets/thumbnails/' + 'deck_lid' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Deck Lid'),
    GradeBDY(
        partCode: '194',
        imagePath: 'assets/thumbnails/' + 'hatch' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Hatch'),
    GradeBDY(
        partCode: '1702',
        imagePath: 'assets/thumbnails/' + 'tailgate_2' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7],
        partName: 'Tailgate 7'),
    GradeBDY(
        partCode: '251',
        imagePath: 'assets/thumbnails/' + 'dashboard' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4, 5, 6, 7, 8, 9],
        partName: 'Dashboard'),
    GradeBDY(
        partCode: '560',
        imagePath: 'assets/thumbnails/' + 'wheel_wheel_cover' + '_ic.png',
        numberOfdamageLocations: [1, 2, 3, 4],
        partName: 'Wheel/Wheel Cover'),
  ];

  final Map<String, String> imgFilesName = {
    '100': 'front_clip',
    '109': 'radiator_support_cut',
    '1041': 'grille1',
    '1042': 'grille2',
    '105': 'front_bumper_header',
    '190': 'rear_bumper_end_panel',
    '117': 'hood',
    '110': 'fender',
    '120': 'front_door',
    '140': 'back_door',
    '1401': 'rear_door',
    '130': 'rear_split_door',
    '1601': '2_dr_quarter',
    '160': '4_dr_quarter',
    '1602': 'suv_quarter_panel_2_dr',
    '1603': 'suv_quarter_panel_4_dr',
    '194': 'pickup_truck_bedside',
    '155': 'pickup_truck_bed',
    '170': 'tailgate',
    '152': 'roof',
    '1701': 'deck_lid',
    '1941': 'hatch',
    '1702': 'tailgate_2',
    '251': 'dashboard',
    '560': 'wheel_wheel_cover'
  };
  Map<String, String> get listImgFilesName {
    return imgFilesName;
  }

  final List<String> damageType = [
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
  List<String> get listDamageType {
    return damageType;
  }

  List<GradeBDY> get listAutoBDY {
    return listParts;
  }
}
