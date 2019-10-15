import 'package:parts_grading/gradeController/gradeBDY.dart';

class ListAutoBodayParts{

List<GradeBDY> listParts = [
 GradeBDY(
          imagePath: 'assets/images/front_clip.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8,9],
          partName: 'Front Clip'),
  GradeBDY(
          imagePath: 'assets/images/' + 'radiator_support_cut' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8,9],
          partName: 'Radiator Support/Cut'),
          GradeBDY(
          imagePath: 'assets/images/' + 'grille1' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7],
          partName: 'Grille 1'),

          GradeBDY(
          imagePath: 'assets/images/' + 'grille2' + '.png',
          numberOfdamageLocations: [3,4,7],// 3, 4 or 7
          partName: 'Grille 2'),

               GradeBDY(
          imagePath: 'assets/images/' + 'front_bumper_header' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7],
          partName: 'Front Bumper & Header'),

               GradeBDY(
          imagePath: 'assets/images/' + 'rear_bumper_end_panel' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6],
          partName: 'Rear Bumper & End Panel'),

           GradeBDY(
          imagePath: 'assets/images/' + 'hood' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8,9],
          partName: 'Hood'),


           GradeBDY(
          imagePath: 'assets/images/' + 'fender' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7],
          partName: 'Fender'),

           GradeBDY(
          imagePath: 'assets/images/' + 'front_door' + '.png',
          numberOfdamageLocations:[1,2,3,4,5,6,7,8],
          partName: 'Front Door'),

           GradeBDY(
          imagePath: 'assets/images/' + 'back_door' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8],
          partName: 'Back Door'),

           GradeBDY(
          imagePath: 'assets/images/' + 'rear_door' + '.png',
          numberOfdamageLocations: 9,
          partName: 'Rear Door'),

           GradeBDY(
          imagePath: 'assets/images/' + 'rear_split_door' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7],
          partName: 'Rear Split Door'),

           GradeBDY(
          imagePath: 'assets/images/' + '2_dr_quarter' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8],
          partName: '2-Dr Quater'),

          GradeBDY(
          imagePath: 'assets/images/' + '4_dr_quarter' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8],
          partName: '4-Dr Quater'),

           GradeBDY(
          imagePath: 'assets/images/' + 'suv_quarter_panel_2_dr' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8],
          partName: 'SUV Quarter Panel (2 Door)'),

           GradeBDY(
          imagePath: 'assets/images/' + 'suv_quarter_panel_4_dr' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8],
          partName: 'SUV Quarter Panel (4 Door)'),


           GradeBDY(
          imagePath: 'assets/images/' + 'pickup_truck_bedside' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8],
          partName: 'Pickup Truck Bedside'),

              GradeBDY(
          imagePath: 'assets/images/' + 'pickup_truck_bed' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8,9],
          partName: 'Pickup Truck Bed'),

          GradeBDY(
          imagePath: 'assets/images/' + 'tailgate' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8,9],
          partName: 'tailgate 9'),

            GradeBDY(
          imagePath: 'assets/images/' + 'roof' + '.png',
          numberOfdamageLocations:[1,2,3,4,5,6,7,8,9],
          partName: 'roof'),

            GradeBDY(
          imagePath: 'assets/images/' + 'deck_lid' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7],
          partName: 'Deck Lid'),
      GradeBDY(
          imagePath: 'assets/images/' + 'hatch' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7],
          partName: 'Hatch'),
      GradeBDY(
          imagePath: 'assets/images/' + 'tailgate_2' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7],
          partName: 'Tailgate 7'),

             GradeBDY(
          imagePath: 'assets/images/' + 'dashboard' + '.png',
          numberOfdamageLocations: [1,2,3,4,5,6,7,8,9],
          partName: 'Dashboard'),

                GradeBDY(
          imagePath: 'assets/images/' + 'wheel_wheel_cover' + '.png',
          numberOfdamageLocations: [1,2,3,4],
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

  List<GradeBDY>  get listAutoBDY {

    return listParts;
  }


}