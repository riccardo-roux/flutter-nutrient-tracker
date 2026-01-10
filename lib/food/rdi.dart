import 'dart:math';

import 'package:flutter_nutrient_tracker/food/absorption.dart';
import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

enum GenderData { male, female, pregnantFemale, lactatingFemale }

const CHOLINE = RDIAndTULTable(
  RDITable(
    [125, 150, 200, 250],
    [375, 550, 550, 550, 550, 550],
    [375, 400, 425, 425, 425, 425],
    [450, 450, 450],
    [550, 550, 550],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 1, 1],
    [2, 3, 3.5, 3.5, 3.5, 3.5],
    [2, 3, 3.5, 3.5, 3.5, 3.5],
    [3, 3.5, 3.5],
    [3, 3.5, 3.5],
    -3,
  ),
);

const VITAMIN_A = RDIAndTULTable(
  RDITable(
    [400, 500, 300, 400],
    [600, 900, 900, 900, 900, 900],
    [600, 700, 700, 700, 700, 700],
    [750, 770, 770],
    [1200, 1300, 1300],
    -6,
  ),
  RDITable(
    [600, 600, 600, 900],
    [1700, 2800, 3000, 3000, 3000, 3000],
    [1700, 2800, 3000, 3000, 3000, 3000],
    [2800, 3000, 3000],
    [2800, 3000, 3000],
    -6,
  ),
);

const VITAMIN_C = RDIAndTULTable(
  RDITable(
    [40, 50, 15, 25],
    [45, 75, 90, 90, 90, 90],
    [45, 65, 75, 75, 75, 75],
    [80, 85, 85],
    [1200, 1300, 1300],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 400, 650],
    [1200, 1800, 2000, 2000, 2000, 2000],
    [1200, 1800, 2000, 2000, 2000, 2000],
    [1800, 2000, 2000],
    [1800, 2000, 2000],
    -3,
  ),
);

const VITAMIN_D = RDIAndTULTable(
  RDITable(
    [10, 10, 15, 15],
    [15, 15, 15, 15, 15, 20],
    [15, 15, 15, 15, 15, 20],
    [15, 15, 15],
    [15, 15, 15],
    -6,
  ),
  RDITable(
    [25, 38, 63, 75],
    [100, 100, 100, 100, 100, 100],
    [100, 100, 100, 100, 100, 100],
    [100, 100, 100],
    [100, 100, 100],
    -6,
  ),
);

const VITAMIN_E = RDIAndTULTable(
  RDITable(
    [4, 5, 6, 7],
    [11, 15, 15, 15, 15, 15],
    [11, 15, 15, 15, 15, 15],
    [15, 15, 15],
    [19, 19, 19],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 200, 300],
    [600, 800, 1000, 1000, 1000, 1000],
    [600, 800, 1000, 1000, 1000, 1000],
    [800, 1000, 1000],
    [800, 1000, 1000],
    -3,
  ),
);

final VITAMIN_K = RDIAndTULTable(
  RDITable(
    [2, 2.5, 30, 55],
    [60, 75, 120, 120, 120, 120],
    [60, 75, 90, 90, 90, 90],
    [75, 90, 90],
    [75, 90, 90],
    -6,
  ),
  RDITable.noLimit(),
);

final B1 = RDIAndTULTable(
  RDITable(
    [0.2, 0.3, 0.5, 0.6],
    [0.9, 1.2, 1.2, 1.2, 1.2, 1.2],
    [0.9, 1, 1.1, 1.1, 1.1, 1.1],
    [1.4, 1.4, 1.4],
    [1.4, 1.4, 1.4],
    -3,
  ),
  RDITable.noLimit(),
);

const CALCIUM = RDIAndTULTable(
  RDITable(
    [200, 260, 700, 1000],
    [1300, 1300, 1000, 1000, 1000, 1200],
    [1300, 1300, 1000, 1000, 1200, 1200],
    [1300, 1000, 1000],
    [1300, 1000, 1000],
    -3,
  ),
  RDITable(
    [1000, 1500, 2500, 2500],
    [3000, 3000, 2500, 2500, 2000, 2000],
    [3000, 3000, 2500, 2500, 2000, 2000],
    [3000, 2500, 2500],
    [3000, 2500, 2500],
    -3,
  ),
);

class RDI {
  const RDI(this.age, this.genderData);

  ///in years
  final double age;
  final GenderData genderData;

  Food getRDI() {
    return Food(
      mass: 0,
      price: null,
      salt: null,
      total_kcal: null,
      water: null,
      choline: CHOLINE.getQuantity(age, genderData, null),
      vitamins: Vitamins(
        a: VITAMIN_A.getQuantityDefaultAbsorption(age, genderData, .retinol),
        c: VITAMIN_C.getQuantityDefaultAbsorption(age, genderData, .c),
        d: VITAMIN_D.getQuantityDefaultAbsorption(age, genderData, .d2),
        e: VITAMIN_E.getQuantityDefaultAbsorption(age, genderData, .e),
        k: VITAMIN_K.getQuantityDefaultAbsorption(age, genderData, .k1),
        b1: B1.getQuantity(age, genderData, null),
        b2: null, //TODO
        b3: null, //TODO
        b6: null, //TODO
        folate: null, //TODO
        b12: null, //TODO
        b5: null, //TODO
        b7: null, //TODO
      ),
      minerals: Minerals(
        calcium: CALCIUM.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantCalcium, //TODO not sure
        ),
        chromium: null, //TODO
        //TODO
      ),
      carbs: Carbs(sugars: Sugars()),
      lipids: Lipids(
        omega3: Omega3(
          //TODO EPA/DHA
        ),
        //TODO total
      ),
      proteins: Proteins(
        //TODO
      ),
    );
  }
}

class RDIAndTULTable {
  const RDIAndTULTable(this.rdi, this.tul);

  final RDITable rdi;
  final RDITable tul;

  Interval getInterval(double age, GenderData genderData) {
    final rdiValue = rdi.getRDIValue(age, genderData);
    final tulValue = tul.getRDIValue(age, genderData);

    return Interval(rdiValue, tulValue);
  }

  Quantity getQuantity(
    double age,
    GenderData genderData,
    Interval? absorption,
  ) {
    return Quantity(getInterval(age, genderData), absorption);
  }

  Quantity getQuantityDefaultAbsorption(
    double age,
    GenderData genderData,
    AbsorptionData absortionData,
  ) {
    return getQuantity(age, genderData, getDefaultAbsorption(absortionData));
  }
}

class RDITable {
  const RDITable(
    this.child,
    this.male,
    this.female,
    this.pregnantFemale,
    this.lactatingFemale,
    this.powerOfTen,
  );

  RDITable.noLimit()
    : this(
        [double.infinity, double.infinity, double.infinity, double.infinity],
        [double.infinity, double.infinity, double.infinity, double.infinity],
        [double.infinity, double.infinity, double.infinity, double.infinity],
        [double.infinity, double.infinity, double.infinity, double.infinity],
        [double.infinity, double.infinity, double.infinity, double.infinity],
        0,
      );

  ///0-6 months
  ///6-12 months
  ///1-3y
  ///4-8y
  final List<double> child;

  ///9-13y
  ///14-18y
  ///19-30y
  ///31-50y
  ///51-70y
  ///>70y
  final List<double> male;

  ///9-13y
  ///14-18y
  ///19-30y
  ///31-50y
  ///51-70y
  ///>70y
  final List<double> female;

  ///14-18y
  ///19-30y
  ///31-50y
  final List<double> pregnantFemale;

  ///14-18y
  ///19-30y
  ///31-50y
  final List<double> lactatingFemale;

  final int powerOfTen;

  double getRDIValue(double age, GenderData genderData) {
    return getRDIValueWithoutPower(age, genderData) * pow(10, powerOfTen);
  }

  double getRDIValueWithoutPower(double age, GenderData genderData) {
    switch (age) {
      case < 0.5:
        return child[0];

      case < 1:
        return child[1];

      case < 4:
        return child[2];

      case < 9:
        return child[3];

      case < 14:
        return genderData == .male ? male[0] : female[0];

      case < 19:
        switch (genderData) {
          case .male:
            return male[1];
          case .female:
            return female[1];
          case .pregnantFemale:
            return pregnantFemale[0];
          case .lactatingFemale:
            return lactatingFemale[0];
        }

      case < 31:
        switch (genderData) {
          case .male:
            return male[2];
          case .female:
            return female[2];
          case .pregnantFemale:
            return pregnantFemale[1];
          case .lactatingFemale:
            return lactatingFemale[1];
        }

      case < 51:
        switch (genderData) {
          case .male:
            return male[3];
          case .female:
            return female[3];
          case .pregnantFemale:
            return pregnantFemale[2];
          case .lactatingFemale:
            return lactatingFemale[2];
        }

      case < 70:
        return genderData == .male ? male[4] : female[4];

      default:
        return genderData == .male ? male[5] : female[5];
    }
  }
}
