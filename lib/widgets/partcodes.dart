import 'package:flutter/material.dart';
import 'package:parts_grading/widgets/mechanical.dart';
import 'package:parts_grading/widgets/autobody.dart';
import 'package:parts_grading/widgets/miscPartGrading.dart';

class PartCodes extends StatefulWidget {
  @override
  _PartCodesState createState() => _PartCodesState();
}

class _PartCodesState extends State<PartCodes> {
  var bodyPartTypesSortedNum;

  static var bodyPartTypes = {
    '100': 'Front end Assembly',
    '102': 'Header Panel',
    '101': 'Front Bumper',
    '103': 'Spoiler / Valence, Front',
    '1041': 'Grille 1',
    '1042': 'Grille 2',
    '105': 'Bumper Assembly, Front',
    '108': 'Bumper Shock',
    '109': 'Radiator Core Support',
    '110': 'Fender',
    '117': 'Hood',
    '120': 'Door Assembly, Front',
    '130': 'Door Assembly, Rear of Back',
    '140': 'Back Door',
    '150': 'Rear Clip',
    '152': 'Roof Assembly',
    '154': 'Pickup Truck Cab(Shell)',
    '155': 'Pickup Box Rear',
    '159': 'Quarter Repair Panel',
    '160': 'Quarter Panel Assembly',
    '1601': '2-Dr Quarter',
    '1602': 'SUV Quarter Panel (2 Door)',
    '1603': 'SUV Quarter Panel (4 Door)',
    '164': 'Cab Clip',
    '169': 'Spoiler, Rear',
    '170': 'Decklid/Tailgate',
    '190': 'Bumper Assembly, Rear',
    '194': 'Tail Panel',
    '195': 'Tail Finish Panel',
    '197': 'Fuel Tank',
    '198': 'Center Pillar',
    '311': 'Oil Pan',
  };

  //var bodyPartTypesSortedNum = bodyPartTypes.toList().sort();

  static var mechanicalPartTypes = {
    '118': 'Hood Hinge',
    '125': 'Door Windows Regulator, Front',
    '135': 'Door Window Regulator, Rear',
    '163': 'Tail gate Window Regulator',
    '185': 'Rear Window Washer Motor',
    '188': 'Rear Window Washer Motor',
    '512': 'Lower Control Arm, Front',
    '513': 'Lower Control Arm, Rear',
    '300': 'Engine Assembly',
    '302': 'Cylinder Block',
    '303': 'Crankshaft',
    '305': 'Camshaft',
    '306': 'Cylinder Head',
    '309': 'Harmonic Balancer',
    '320': 'Carburator',
    '321': 'Turbocharger/Supercharger',
    '322': 'Fuel Injection Parts',
    '323': 'Fuel Pump Assembly',
    '324': 'Water Pump',
    '326': 'Fan Clutch',
    '337': 'Throttle Body/Valve Assembly',
    '341': 'Air Injuction Pump',
    '349': 'Camshaft Housing',
    '370': 'Fuel Injection Pump',
    '372': 'Vaccum Pump',
    '400': 'Transmission/Transaxle Assembly',
    '401': 'Overdrive Unit',
    '406': 'Pressure Plate',
    '407': 'Torque Converter',
    '409': 'Flywheel/Flex',
    '410': 'Clutch Disc',
    '412': 'Transfer Case Assembly',
    '417': 'Clutch Master Cylinder',
    '418': 'Clutch Slave Cylinder',
    '420': 'Transfer Case Motor',
    '430': 'Drive Shaft,Front',
    '434': 'Axle Assembly, Front',
    '435': 'Axle Assembly, Rear',
    '440': 'Carrier Assembly',
    '476': 'Beam Axle, Loaded',
    '490': 'Stub Axle, Rear',
    '505': 'Upper Control Arm, Rear',
    '510': 'Knee',
    '511': 'Upper Control Arm, Front',
    '238': 'Steering Column',
    '257': 'Speedometer Head/Cluster 515 Spindle/Knucle, Front',
    '516': 'Leaf Sring',
    '517': 'Coil Spring',
    '518': 'Leaf Spring, Rear',
    '520': 'Front Axle I-Beam',
    '521': 'Torsion Bar',
    '524': 'Stabilizer Bar',
    '527': 'Strut',
    '530': 'Brakes, Front',
    '533': 'Brakes, Rear',
    '536': 'Caliper',
    '540': 'Power Brake Booster',
    '541': 'Brake Master Cylinder',
    '545': 'Anti Lock Brake Parts',
    '551': 'Steering Gear/Rack & Pinion',
    '553': 'Power Steering Pump',
    '600': 'Battery (Hydrid or Electric Vehicle',
    '601': 'Alternator',
    '604': 'Starter Motor',
    '615': 'Blower Motoor',
    '617': 'Power Window Motor',
    '618': 'Power Window Motor',
    '619': 'Headlamp',
    '620': 'Wiper Motor, Windshiel',
    '621': 'Wiper Transmission',
    '629': 'Electrical Switch',
    '633': 'Ignition Switch',
    '634': 'Convertible Top Motor',
    '635': 'Convertible Top Lift',
    '642': 'Electric Door Motor',
    '655': 'Temperature Control',
    '674': 'Radiator or Condenser Fan Motor/Assy',
    '675': 'Radiator',
    '677': 'Heater Assembly',
    '679': 'Air Conditioner Condenser',
    '682': 'Air Conditioner Compressor',
    '684': 'Air Conditioner Compressor Clutch',
    '318': 'Engine Oil Cooler',
    '676': 'Heater Core',
    '319': 'Air Cleaner',
    '325': 'Fan Blade',
    '327': 'Exhaust Manifold',
    '329': 'Intake Manifold',
    '336': 'Air Flow Meter',
    '638': 'A/V Equipment (Radio)',
    '610': 'Coil',
  };

  static var miscPartTypes = {
    '253': 'Airbag',
    '251': 'Dash Panel',
    '270': 'Windshield Glass',
    '275': 'Back Glass',
    '277': 'Door Glass, Front',
    '278': 'Door Glass, Rear',
    '279': 'Door Vent Glass, Rear',
    '280': 'Door Vent Glass, Front',
    '284': 'Quarter Glass',
    '288': 'Roof Glass',
    '114': 'Headlamp Assembly',
    '116': 'Front Lamp',
    '166': 'Tail Lamp',
    '168': 'Side Marker Lamps, Rear',
    '176': 'High Mounted Stop Lamp',
    '630': 'Headlamp Door/Cover',
    '128': 'Side View Mirror',
    '560': 'Wheel',
    '570': 'Wheel Cover',
  };
//  static var listPartsAll = [
//    ...bodyPartTypes,
//    ...miscPartTypes,
//    ...mechanicalPartTypes
//  ];

  static var listPartsAll = [
    {'100': 'Front end Assembly'},
    {'102': 'Header Panel'},
    {'101': 'Front Bumper'},
    {'103': 'Spoiler / Valence, Front'},
    {'1041': 'Grille 1'},
    {'1042': 'Grille 2'},
    {'105': 'Bumper Assembly, Front'},
    {'108': 'Bumper Shock'},
    {'109': 'Radiator Core Support'},
    {'110': 'Fender'},
    {'117': 'Hood'},
    {'120': 'Door Assembly, Front'},
    {'130': 'Door Assembly, Rear of Back'},
    {'140': 'Back Door'},
    {'150': 'Rear Clip'},
    {'152': 'Roof Assembly'},
    {'154': 'Pickup Truck'},
    {'155': 'Pickup Box Rear'},
    {'159': 'Quarter Repair Panel'},
    {'160': 'Quarter Panel Assembly'},
    {'1601': '2-Dr Quarter'},
    {'1602': 'SUV Quarter Panel (2 Door)'},
    {'1603': 'SUV Quarter Panel (4 Door)'},
    {'164': 'Cab Clip'},
    {'169': 'Spoiler, Rear'},
    {'170': 'Decklid/Tailgate'},
    {'1701': 'Deck Lid'},
    {'1702': 'Tailgate 7'},
    {'190': 'Bumper Assembly, Rear'},
    {'194': 'Tail Panel'},
    {'195': 'Tail Finish Panel'},
    {'197': 'Fuel Tank'},
    {'198': 'Center Pillar'},
    {'311': 'Oil Pan'},
    {'118': 'Hood Hinge'},
    {'125': 'Door Windows Regulator, Front'},
    {'135': 'Door Window Regulator, Rear'},
    {'163': 'Tail gate Window Regulator'},
    {'185': 'Rear Window Washer Motor'},
    {'188': 'Rear Window Washer Motor'},
    {'512': 'Lower Control Arm, Front'},
    {'513': 'Lower Control Arm, Rear'},
    {'300': 'Engine Assembly'},
    {'302': 'Cylinder Block'},
    {'303': 'Crankshaft'},
    {'305': 'Camshaft'},
    {'306': 'Cylinder Head'},
    {'309': 'Harmonic Balancer'},
    {'320': 'Carburetor'},
    {'321': 'Turbocharger/Supercharger'},
    {'322': 'Fuel Injection Parts'},
    {'323': 'Fuel Pump Assembly'},
    {'324': 'Water Pump'},
    {'326': 'Fan Clutch'},
    {'337': 'Throttle Body/Valve Assembly'},
    {'341': 'Air Injection Pump'},
    {'349': 'Camshaft Housing'},
    {'370': 'Fuel Injection Pump'},
    {'372': 'Vacuum Pump'},
    {'400': 'Transmission/Transaxle Assembly'},
    {'401': 'Overdrive Unit'},
    {'406': 'Pressure Plate'},
    {'407': 'Torque Converter'},
    {'409': 'Flywheel/Flex'},
    {'410': 'Clutch Disc'},
    {'412': 'Transfer Case Assembly'},
    {'417': 'Clutch Master Cylinder'},
    {'418': 'Clutch Slave Cylinder'},
    {'420': 'Transfer Case Motor'},
    {'430': 'Drive Shaft,Front'},
    {'434': 'Axle Assembly, Front'},
    {'435': 'Axle Assembly, Rear'},
    {'440': 'Carrier Assembly'},
    {'476': 'Beam Axle, Loaded'},
    {'490': 'Stub Axle, Rear'},
    {'505': 'Upper Control Arm, Rear'},
    {'510': 'Knee'},
    {'511': 'Upper Control Arm, Front'},
    {'238': 'Steering Column'},
    {'257': 'Speedometer Head/Cluster'},
    {'515': 'Spindle/Knuckle, Front'},
    {'516': 'Leaf Spring'},
    {'517': 'Coil Spring'},
    {'518': 'Leaf Spring, Rear'},
    {'520': 'Front Axle I-Beam'},
    {'521': 'Torsion Bar'},
    {'524': 'Stabilizer Bar'},
    {'527': 'Strut'},
    {'530': 'Brakes, Front'},
    {'533': 'Brakes, Rear'},
    {'536': 'Caliper'},
    {'540': 'Power Brake Booster'},
    {'541': 'Brake Master Cylinder'},
    {'545': 'Anti Lock Brake Parts'},
    {'551': 'Steering Gear/Rack & Pinion'},
    {'553': 'Power Steering Pump'},
    {'600': 'Battery (Hydride or Electric Vehicle'},
    {'601': 'Alternator'},
    {'604': 'Starter Motor'},
    {'615': 'Blower Motor'},
    {'617': 'Power Window Motor'},
    {'618': 'Power Window Motor'},
    {'619': 'Headlamp Motor'},
    {'620': 'Wiper Motor, Windshield'},
    {'621': 'Wiper Transmission'},
    {'629': 'Electrical Switch'},
    {'633': 'Ignition Switch'},
    {'634': 'Convertible Top Motor'},
    {'635': 'Convertible Top Lift'},
    {'642': 'Electric Door Motor'},
    {'655': 'Temperature Control'},
    {'674': 'Radiator or Condenser Fan Motor/Assy'},
    {'675': 'Radiator'},
    {'677': 'Heater Assembly'},
    {'679': 'Air Conditioner Condenser'},
    {'682': 'Air Conditioner Compressor'},
    {'684': 'Air Conditioner Compressor Clutch'},
    {'318': 'Engine Oil Cooler'},
    {'676': 'Heater Core'},
    {'319': 'Air Cleaner'},
    {'325': 'Fan Blade'},
    {'327': 'Exhaust Manifold'},
    {'329': 'Intake Manifold'},
    {'336': 'Air Flow Meter'},
    {'638': 'A/V Equipment (Radio)'},
    {'610': 'Coil'},
    {'253': 'Airbag'},
    {'251': 'Dash Panel'},
    {'270': 'Windshield Glass'},
    {'275': 'Back Glass'},
    {'277': 'Door Glass, Front'},
    {'278': 'Door Glass, Rear'},
    {'279': 'Door Vent Glass, Rear'},
    {'280': 'Door Vent Glass, Front'},
    {'284': 'Quarter Glass'},
    {'288': 'Roof Glass'},
    {'114': 'Headlamp Assembly'},
    {'116': 'Front Lamp'},
    {'166': 'Tail Lamp'},
    {'168': 'Side Marker Lamps, Rear'},
    {'176': 'High Mounted Stop Lamp'},
    {'630': 'Headlamp Door/Cover'},
    {'128': 'Side View Mirror'},
    {'560': 'Wheel'},
    {'570': 'Wheel Cover'}
  ];

  var listPartsAllByCode;
  var listPartsAllByName;

  @override
  Widget build(BuildContext context) {
    // listPartsAll = [...bodyPartTypes, ...miscPartTypes, ...mechanicalPartTypes ];
    // listPartsAllByCode = listPartsAll;

    // listPartsAllByCode.sort((a, b) => a.keys.first.toString()
    //                                           .compareTo(b.keys.first.toString()));
    // listPartsAll.sort((a, b) => a.values.first.toString()
    //                                           .compareTo(b.values.first.toString()));

    var selectedPart;
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Part Types'),
      ),
      body: Builder(builder: (BuildContext context) {
        var myAppBar = AppBar(
          title: const Text('Miscellaneous Parts'),
        );
        var deviceHeight = MediaQuery.of(context).size.height;
        var deviceWidth = MediaQuery.of(context).size.width;

        return Center(
          child: Container(
            padding: const EdgeInsets.all(10.0),
            width: deviceWidth,
            height: deviceHeight,
            child: Column(
              //list parts
              children: <Widget>[
                SizedBox(
                  height: deviceHeight / 10,
                  child: Row(
                      //sorting Buttons
                      children: <Widget>[
                        Flexible(
                          flex: 1,
                          fit: FlexFit.tight,
                          child: ElevatedButton(
                            style: TextButton.styleFrom(
                              primary: Colors.yellowAccent,
                              backgroundColor: Colors.black12,
                            ),
                            child: SizedBox(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              //width: 163.0,
                              child: const Center(
                                child: Text(
                                  'Sort by Part Codes',
                                ),
                              ),
                            ),
                            onPressed: () {
                              listPartsAll.sort((a, b) => a.keys.first
                                  .toString()
                                  .compareTo(b.keys.first.toString()));
                              setState(() {});
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        Flexible(
                          flex: 1,
                          fit: FlexFit.tight,
                          child: ElevatedButton(
                            style: TextButton.styleFrom(
                              primary: Colors.amberAccent,
                              backgroundColor: Colors.black12,
                            ),
                            child: Container(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              //width: 163.0,
                              child: const Center(
                                child: Text('Sort by Name'),
                              ),
                            ),
                            onPressed: () {
                              listPartsAll.sort((a, b) => a.values.first
                                  .toString()
                                  .compareTo(b.values.first.toString()));
                              setState(() {});
                            },
                          ),
                        ),
                      ]),
                ),
                const SizedBox(height: 4.0),
                Expanded(
                  //Displays list all parts
                  child: ListView.builder(
                    itemCount: listPartsAll.length,
                    itemBuilder: (BuildContext context, int index1) {
                      return Column(
                        children: <Widget>[
                          ElevatedButton(
                            child: SizedBox(
                              height: (deviceHeight -
                                      myAppBar.preferredSize.height -
                                      106) /
                                  8,
                              width: deviceWidth - 10,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  listPartsAll[index1].keys.first.toString() +
                                      ' : ' +
                                      listPartsAll[index1]
                                          .values
                                          .first
                                          .toString(),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            onPressed: () {
                              selectedPart = listPartsAll[index1].keys.first;

                              // var listPartsAll = [...bodyPartTypes, ...miscPartTypes, ...mechanicalPartTypes ];
                              if (bodyPartTypes.containsKey(selectedPart)) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Autobody(
                                      selectedPartCode: selectedPart.toString(),
                                    ),
                                  ),
                                );
                              } else if (mechanicalPartTypes
                                  .containsKey(selectedPart)) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Mechanical(),
                                  ),
                                );
                              } else if (miscPartTypes
                                  .containsKey(selectedPart)) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MiscPartGrading(
                                        selectedPart: selectedPart),
                                  ),
                                );
                              }
                            },
                          ),
                          const Divider(height: 4.0),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
