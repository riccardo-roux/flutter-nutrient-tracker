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

//Most of the RDIs and TULs come from https://ods.od.nih.gov/HealthInformation/nutrientrecommendations.aspx

const MIN_PROTEIN_PER_KG_OF_BODY_WEIGHT = 1.6;

enum GenderData { male, female, pregnantFemale, lactatingFemale }

final WATER = RDIAndTULTable(
  RDITable(
    [0.7, 0.8, 1.3, 1.7],
    [2.4, 3.3, 3.7, 3.7, 3.7, 3.7],
    [2.1, 2.3, 2.7, 2.7, 2.7, 2.7],
    [3, 3, 3],
    [3.8, 3.8, 3.8],
    3,
  ),
  RDITable.noLimit(),
);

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
    0,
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

final B2 = RDIAndTULTable(
  RDITable(
    [0.3, 0.4, 0.5, 0.6],
    [0.9, 1.3, 1.3, 1.3, 1.3, 1.3],
    [0.9, 1, 1.1, 1.1, 1.1, 1.1],
    [1.4, 1.4, 1.4],
    [1.6, 1.6, 1.6],
    -3,
  ),
  RDITable.noLimit(),
);

const B3 = RDIAndTULTable(
  RDITable(
    [2, 4, 6, 8],
    [12, 16, 16, 16, 16, 16],
    [12, 14, 14, 14, 14, 14],
    [18, 18, 18],
    [17, 17, 17],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 10, 15],
    [20, 30, 35, 35, 35, 35],
    [20, 30, 35, 35, 35, 35],
    [30, 35, 35],
    [30, 35, 35],
    -3,
  ),
);

const B6 = RDIAndTULTable(
  RDITable(
    [0.1, 0.3, 0.5, 0.6],
    [1, 1.3, 1.3, 1.3, 1.7, 1.7],
    [1, 1.2, 1.3, 1.3, 1.5, 1.5],
    [1.9, 1.9, 1.9],
    [2, 2, 2],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 30, 40],
    [60, 80, 100, 100, 100, 100],
    [60, 80, 100, 100, 100, 100],
    [80, 100, 100],
    [80, 100, 100],
    -3,
  ),
);

const FOLATE = RDIAndTULTable(
  RDITable(
    [65, 80, 150, 200],
    [300, 400, 400, 400, 400, 400],
    [300, 400, 400, 400, 400, 400],
    [600, 600, 600],
    [500, 500, 500],
    -6,
  ),
  RDITable(
    [double.infinity, double.infinity, 300, 400],
    [600, 800, 1000, 1000, 1000, 1000],
    [600, 800, 1000, 1000, 1000, 1000],
    [800, 1000, 1000],
    [800, 1000, 1000],
    -6,
  ),
);

final B12 = RDIAndTULTable(
  RDITable(
    [0.4, 0.5, 0.9, 1.2],
    [1.8, 2.4, 2.4, 2.4, 2.4, 2.4],
    [1.8, 2.4, 2.4, 2.4, 2.4, 2.4],
    [2.6, 2.6, 2.6],
    [2.8, 2.8, 2.8],
    -6,
  ),
  RDITable.noLimit(),
);

final B5 = RDIAndTULTable(
  RDITable(
    [1.7, 1.8, 2, 3],
    [4, 5, 5, 5, 5, 5],
    [4, 5, 5, 5, 5, 5],
    [6, 6, 6],
    [7, 7, 7],
    -3,
  ),
  RDITable.noLimit(),
);

final B7 = RDIAndTULTable(
  RDITable(
    [5, 6, 8, 12],
    [20, 25, 30, 30, 30, 30],
    [20, 25, 30, 30, 30, 30],
    [30, 30, 30],
    [35, 35, 35],
    -6,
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

final CHROMIUM = RDIAndTULTable(
  RDITable(
    [0.2, 5.5, 11, 15],
    [25, 35, 35, 35, 30, 30],
    [21, 24, 25, 25, 20, 20],
    [29, 30, 30],
    [44, 45, 45],
    -6,
  ),
  RDITable.noLimit(),
);

const COPPER = RDIAndTULTable(
  RDITable(
    [200, 220, 340, 440],
    [700, 890, 900, 900, 900, 900],
    [700, 890, 900, 900, 900, 900],
    [1000, 1000, 1000],
    [1300, 1300, 1300],
    -6,
  ),
  RDITable(
    [double.infinity, double.infinity, 1000, 3000],
    [5000, 8000, 10000, 10000, 10000, 10000],
    [5000, 8000, 10000, 10000, 10000, 10000],
    [8000, 10000, 10000],
    [8000, 10000, 10000],
    -6,
  ),
);

const IODINE = RDIAndTULTable(
  RDITable(
    [110, 130, 90, 90],
    [120, 150, 150, 150, 150, 150],
    [120, 150, 150, 150, 150, 150],
    [220, 220, 220],
    [290, 290, 290],
    -6,
  ),
  RDITable(
    [0.7, 0.9, 1.3, 2.2],
    [10, 10, 10, 10, 10, 10],
    [10, 10, 10, 10, 10, 10],
    [10, 10, 10],
    [10, 10, 10],
    -3,
  ),
);

const IRON = RDIAndTULTable(
  RDITable(
    [0.27, 11, 7, 10],
    [8, 11, 8, 8, 8, 8],
    [8, 15, 18, 18, 8, 8],
    [27, 27, 27],
    [10, 9, 9],
    -3,
  ),
  RDITable(
    [40, 40, 40, 40],
    [40, 45, 45, 45, 45, 45],
    [40, 45, 45, 45, 45, 45],
    [45, 45, 45],
    [45, 45, 45],
    -3,
  ),
);

const MAGNESIUM = RDIAndTULTable(
  RDITable(
    [30, 75, 80, 130],
    [240, 410, 400, 420, 420, 420],
    [240, 360, 310, 320, 320, 320],
    [400, 350, 360],
    [360, 310, 320],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 65, 110],
    [350, 350, 350, 350, 350, 350],
    [350, 350, 350, 350, 350, 350],
    [350, 350, 350],
    [350, 350, 350],
    -3,
  ),
);

const MANGANESE = RDIAndTULTable(
  RDITable(
    [0.003, 0.6, 1.2, 1.5],
    [1.9, 2.2, 2.3, 2.3, 2.3, 2.3],
    [1.6, 1.6, 1.8, 1.8, 1.8, 1.8],
    [2, 2, 2],
    [2.6, 2.6, 2.6],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 2, 3],
    [6, 9, 11, 11, 11, 11],
    [6, 9, 11, 11, 11, 11],
    [9, 11, 11],
    [9, 11, 11],
    -3,
  ),
);

const PHOSPHORUS = RDIAndTULTable(
  RDITable(
    [100, 275, 460, 500],
    [1250, 1250, 700, 700, 700, 700],
    [1250, 1250, 700, 700, 700, 700],
    [1250, 700, 700],
    [1250, 700, 700],
    -3,
  ),
  RDITable(
    [double.infinity, double.infinity, 3, 3],
    [4, 4, 4, 4, 4, 3],
    [4, 4, 4, 4, 4, 3],
    [3.5, 3.5, 3.5],
    [4, 4, 4],
    0,
  ),
);

const SELENIUM = RDIAndTULTable(
  RDITable(
    [15, 20, 20, 30],
    [40, 55, 55, 55, 55, 55],
    [40, 55, 55, 55, 55, 55],
    [60, 60, 60],
    [70, 70, 70],
    -6,
  ),
  RDITable(
    [45, 60, 90, 150],
    [280, 400, 400, 400, 400, 400],
    [280, 400, 400, 400, 400, 400],
    [400, 400, 400],
    [400, 400, 400],
    -6,
  ),
);

const ZINC = RDIAndTULTable(
  RDITable(
    [2, 3, 3, 5],
    [8, 11, 11, 11, 11, 11],
    [8, 9, 8, 8, 8, 8],
    [12, 11, 11],
    [13, 12, 12],
    -3,
  ),
  RDITable(
    [4, 5, 7, 12],
    [23, 34, 40, 40, 40, 40],
    [23, 34, 40, 40, 40, 40],
    [34, 40, 40],
    [34, 40, 40],
    -3,
  ),
);

final POTASSIUM = RDIAndTULTable(
  RDITable(
    [400, 860, 2000, 2300],
    [2500, 3000, 3400, 3400, 3400, 3400],
    [2300, 2300, 2600, 2600, 2600, 2600],
    [2600, 2900, 2900],
    [2500, 2800, 2800],
    -3,
  ),
  RDITable.noLimit(),
);

final SODIUM = RDIAndTULTable(
  RDITable(
    [110, 370, 800, 1000],
    [1200, 1500, 1500, 1500, 1500, 1500],
    [1200, 1500, 1500, 1500, 1500, 1500],
    [1500, 1500, 15000],
    [1500, 1500, 15000],
    -3,
  ),
  RDITable.noLimit(),
);

class RDI {
  const RDI(this.age, this.genderData, this.weight, this.proneToKidneyStones);

  ///in years
  final double age;
  final GenderData genderData;
  final int? weight;
  final bool proneToKidneyStones;

  Food getRDI() {
    return Food(
      mass: 0,
      additional_units: null,
      price: null,
      salt: null,
      total_kcal: null,
      water: WATER.getInterval(age, genderData),
      choline: CHOLINE.getQuantity(age, genderData, null),
      oxalates: proneToKidneyStones
          ? Interval.withPowerOfTen(0, 100, -3)
          : null,
      vitamins: Vitamins(
        a: VitaminA(VITAMIN_A.getInterval(age, genderData)),
        c: VITAMIN_C.getQuantityDefaultAbsorption(age, genderData, .c),
        d: VITAMIN_D.getQuantityDefaultAbsorption(age, genderData, .d2),
        e: VITAMIN_E.getQuantityDefaultAbsorption(age, genderData, .e),
        k: VITAMIN_K.getQuantityDefaultAbsorption(age, genderData, .k1),
        b1: B1.getQuantity(age, genderData, null),
        b2: B2.getQuantity(age, genderData, null),
        b3: B3.getQuantity(age, genderData, null),
        b6: B6.getQuantity(age, genderData, null),
        folate: FOLATE.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantFolate,
        ),
        b12: B12.getQuantityDefaultAbsorption(age, genderData, .b12),
        b5: B5.getQuantityDefaultAbsorption(age, genderData, .b5),
        b7: B7.getQuantityDefaultAbsorption(age, genderData, .plantB7),
      ),
      minerals: Minerals(
        calcium: CALCIUM.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantCalcium, //TODO not sure
        ),
        chromium: CHROMIUM.getQuantityDefaultAbsorption(
          age,
          genderData,
          .chromium,
        ),
        copper: COPPER.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantCopper,
        ),
        iodine: IODINE.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantIodine,
        ),
        iron: IRON.getQuantityDefaultAbsorption(age, genderData, .nonHemeIron),
        magnesium: MAGNESIUM.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantMagnesium,
        ),
        manganese: MANGANESE.getQuantity(age, genderData, null),
        phosphorus: PHOSPHORUS.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantPhosphorus,
        ),
        selenium: SELENIUM.getQuantityDefaultAbsorption(
          age,
          genderData,
          .plantSelenium,
        ),
        zinc: ZINC.getQuantityDefaultAbsorption(age, genderData, .plantZinc),
        potassium: POTASSIUM.getQuantity(age, genderData, null),
        sodium: SODIUM.getQuantity(age, genderData, null),
      ),
      carbs: Carbs(sugars: Sugars()),
      lipids: Lipids(
        omega3: Omega3(),
        //TODO total
      ),
      proteins: Proteins(
        total: weight == null
            ? null
            : Quantity(
                Interval(
                  weight!.toDouble() * MIN_PROTEIN_PER_KG_OF_BODY_WEIGHT,
                  double.infinity,
                ),
                null,
              ),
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
