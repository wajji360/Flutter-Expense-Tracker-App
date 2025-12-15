import 'package:fluttter_selfcareapp/bar%20graph/individual_bar.dart';

class BarData {
  final double sunAmount;
  final double monAmount;
  final double tueAmount;
  final double wedAmount;
  final double thurAmount;
  final double friAmount;
  final double satAmount;

  BarData({
    required this.sunAmount,
    required this.monAmount,
    required this.tueAmount,
    required this.wedAmount,
    required this.thurAmount,
    required this.friAmount,
    required this.satAmount,
  });

  List<IndividualBar> barData = [];

  // Intialize
  void initializeBarData() {
    barData = [
      // sun
      IndividualBar(x: 0, y: sunAmount.toInt()),

      // mon
      IndividualBar(x: 1, y: monAmount.toInt()),

      // tue
      IndividualBar(x: 2, y: tueAmount.toInt()),

      // wed
      IndividualBar(x: 3, y: wedAmount.toInt()),


      // thur
      IndividualBar(x: 4, y: thurAmount.toInt()),

      // fri
      IndividualBar(x: 5, y: friAmount.toInt()),

      // sat
      IndividualBar(x: 6, y: satAmount.toInt()),
    ];
  }
}
