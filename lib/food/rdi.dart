import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

enum GenderData { male, female, pregnantFemale, lactatingFemale }

class RDI {
  const RDI(this.age, this.genderData);

  ///in years
  final double age;
  final GenderData genderData;

  double getCholineRDIMin_mg() {
    switch (age) {
      case < 0.5:
        return 125;
      case < 1:
        return 150;
      case < 4:
        return 200;
      case < 9:
        return 250;
      case < 14:
        return 375;
    }

    if (genderData == GenderData.male ||
        genderData == GenderData.lactatingFemale) {
      return 550;
    }

    if (genderData == GenderData.pregnantFemale) {
      return 450;
    }

    switch (age) {
      case < 19:
        return 400;
      default:
        return 425;
    }
  }

  double getCholineRDIMax_mg() {
    switch (age) {
      case < 1:
        return double.infinity;
      case < 9:
        return 1000;
      case < 14:
        return 2000;
      case < 19:
        return 3000;
      default:
        return 3500;
    }
  }

  double getA_RDIMin_mcg() {
    switch (age) {
      case < 0.5:
        return 400;
      case < 1:
        return 500;
      case < 4:
        return 300;
      case < 9:
        return 400;
      case < 14:
        return 600;
    }

    switch (genderData) {
      case .male:
        return 900;
      case .female:
        return 700;
      case .pregnantFemale:
        return age < 19 ? 750 : 770;
      case .lactatingFemale:
        return age < 19 ? 1200 : 1300;
    }
  }

  double getA_RDIMax_mcg() {
    switch (age) {
      case < 4:
        return 600;
      case < 9:
        return 900;
      case < 14:
        return 1700;
      case < 19:
        return 2800;
      default:
        return 3000;
    }
  }

  double getCMin_RDI_mg() {
    switch (age) {
      case < 0.5:
        return 40;
      case < 1:
        return 50;
      case < 4:
        return 15;
      case < 9:
        return 25;
      case < 14:
        return 45;
      case < 19:
        switch (genderData) {
          case .male:
            return 75;
          case .female:
            return 65;
          case .pregnantFemale:
            return 80;
          case .lactatingFemale:
            return 115;
        }
    }

    switch (genderData) {
      case .male:
        return 90;
      case .female:
        return 75;
      case .pregnantFemale:
        return 85;
      case .lactatingFemale:
        return 120;
    }
  }

  double getCMax_RDI_mg() {
    switch (age) {
      case < 1:
        return double.infinity;
      case < 4:
        return 400;
      case < 9:
        return 650;
      case < 14:
        return 1200;
      case < 19:
        return 1800;
      default:
        return 2000;
    }
  }

  double getDMin_RDI_mcg() {
    switch (age) {
      case < 1:
        return 10;
      case < 70:
        return 15;
      default:
        return 20;
    }
  }

  double getDMax_RDI_mcg() {
    switch (age) {
      case < 0.5:
        return 25;
      case < 1:
        return 38;
      case < 4:
        return 63;
      case < 9:
        return 75;
      default:
        return 100;
    }
  }

  double getE_Min_mg() {
    switch (age) {
      case < 0.5:
        return 4;
      case < 1:
        return 5;
      case < 4:
        return 6;
      case < 9:
        return 7;
      case < 14:
        return 11;
      default:
        return genderData == GenderData.lactatingFemale ? 19 : 15;
    }
  }

  double getE_Max_mg() {
    switch (age) {
      case < 1:
        return double.infinity;
      case < 4:
        return 200;
      case < 9:
        return 300;
      case < 14:
        return 600;
      case < 19:
        return 800;
      default:
        return 1000;
    }
  }

  double getK_Min_mcg() {
    switch (age) {
      case < 0.5:
        return 2;
      case < 1:
        return 2.5;
      case < 4:
        return 30;
      case < 9:
        return 55;
      case < 14:
        return 60;
      case < 19:
        return 75;
      default:
        switch (genderData) {
          case .male:
            return 120;
          case .female || .pregnantFemale || .lactatingFemale:
            return 90;
        }
    }
  }

  double getB1_Min_mg() {
    switch (age) {
      case < 0.5:
        return 0.2;
      case < 1:
        return 0.3;
      case < 4:
        return 0.5;
      case < 9:
        return 0.6;
      case < 14:
        return 0.9;
      default:
        switch (genderData) {
          case .male:
            return 1.2;
          case .female:
            return age < 19 ? 1 : 1.1;
          case .pregnantFemale || .lactatingFemale:
            return 1.4;
        }
    }
  }

  double getB2_Min_mg() {
    switch (age) {
      case < 0.5:
        return 0.3;
      case < 1:
        return 0.4;
      case < 4:
        return 0.5;
      case < 9:
        return 0.6;
      case < 14:
        return 0.9;
      default:
        switch (genderData) {
          case .male:
            return 1.3;
          case .female:
            return age < 19 ? 1 : 1.1;
          case .pregnantFemale:
            return 1.4;
          case .lactatingFemale:
            return 1.6;
        }
    }
  }

  double getB3_Min_mg() {
    switch (age) {
      case < 0.5:
        return 2;
      case < 1:
        return 4;
      case < 4:
        return 6;
      case < 9:
        return 8;
      case < 14:
        return 12;
    }

    switch (genderData) {
      case .male:
        return 16;
      case .female:
        return 14;
      case .pregnantFemale:
        return 18;
      case .lactatingFemale:
        return 17;
    }
  }

  double getB3_Max_mg() {
    switch (age) {
      case < 1:
        return double.infinity;
      case < 4:
        return 10;
      case < 9:
        return 15;
      case < 14:
        return 20;
      case < 19:
        return 30;
      default:
        return 35;
    }
  }

  double getB6_Min_mg() {
    switch (age) {
      case < 0.5:
        return 0.1;
      case < 1:
        return 0.3;
      case < 4:
        return 0.5;
      case < 9:
        return 0.6;
      case < 14:
        return 1;
    }

    switch (genderData) {
      case .male:
        if (age < 51) {
          return 1.3;
        }
        return 1.7;
      case .female:
        switch (age) {
          case < 19:
            return 1.2;
          case < 51:
            return 1.3;
          default:
            return 1.5;
        }
      case .pregnantFemale:
        return 1.9;
      case .lactatingFemale:
        return 2;
    }
  }

  double getB6_Max_mg() {
    switch (age) {
      case < 1:
        return double.infinity;
      case < 4:
        return 30;
      case < 9:
        return 40;
      case < 14:
        return 60;
      case < 19:
        return 80;
      default:
        return 100;
    }
  }

  double getFolateMinMcg() {
    switch (age) {
      case < 0.5:
        return 65;
      case < 1:
        return 80;
      case < 4:
        return 150;
      case < 9:
        return 200;
      case < 14:
        return 300;
      default:
        switch (genderData) {
          case .male || .female:
            return 400;
          case .pregnantFemale:
            return 600;
          case .lactatingFemale:
            return 500;
        }
    }
  }

  double getFolateMaxMcg() {
    switch (age) {
      case < 1:
        return double.infinity;
      case < 4:
        return 300;
      case < 9:
        return 400;
      case < 14:
        return 600;
      case < 19:
        return 800;
      default:
        return 1000;
    }
  }

  double getB12_Min_mcg() {
    switch (age) {
      case < 0.5:
        return 0.4;
      case < 1:
        return 0.5;
      case < 4:
        return 0.9;
      case < 9:
        return 1.2;
      case < 13:
        return 1.8;
      default:
        switch (genderData) {
          case .male || .female:
            return 2.4;
          case .pregnantFemale:
            return 2.6;
          case .lactatingFemale:
            return 2.8;
        }
    }
  }

  double getB5_Min_mg() {
    switch (age) {
      case < 0.5:
        return 1.7;
      case < 1:
        return 1.8;
      case < 4:
        return 2;
      case < 9:
        return 3;
      case < 14:
        return 4;
      default:
        switch (genderData) {
          case .male || .female:
            return 5;
          case .pregnantFemale:
            return 6;
          case .lactatingFemale:
            return 7;
        }
    }
  }

  double getB7_Min_mcg() {
    switch (age) {
      case < 0.5:
        return 5;
      case < 1:
        return 6;
      case < 4:
        return 8;
      case < 9:
        return 12;
      case < 14:
        return 20;
      default:
        switch (genderData) {
          case .pregnantFemale:
            return 30;
          case .lactatingFemale:
            return 35;
          default:
            return age < 19 ? 25 : 30;
        }
    }
  }

  //MINERALS

  double getCalciumMin_mg() {
    switch (age) {
      case < 0.5:
        return 200;
      case < 1:
        return 260;
      case < 4:
        return 700;
      case < 9:
        return 1000;
      case < 19:
        return 1300;
      case < 50:
        return 1000;
      case < 70:
        return genderData == .male ? 1000 : 1200;
      default:
        return 1200;
    }
  }

  double getCalciumMax_mg() {
    switch (age) {
      case < 0.5:
        return 1000;
      case < 1:
        return 1500;
      case < 9:
        return 2500;
      case < 19:
        return 3000;
      case < 51:
        return 2500;
      default:
        return 2000;
    }
  }

  double getChromiumMin_mcg() {
    switch (age) {
      case < 0.5:
        return 0.2;
      case < 1:
        return 5.5;
      case < 4:
        return 11;
      case < 9:
        return 15;
    }

    switch (genderData) {
      case .male:
        switch (age) {
          case < 14:
            return 25;
          case < 51:
            return 35;
          default:
            return 30;
        }
      case .female:
        switch (age) {
          case < 14:
            return 21;
          case < 19:
            return 24;
          case < 51:
            return 25;
          default:
            return 20;
        }

      case .pregnantFemale:
        switch (age) {
          case < 19:
            return 29;
          default:
            return 30;
        }

      case .lactatingFemale:
        return age < 19 ? 44 : 45;
    }
  }

  Food getRDI() {
    return Food(
      mass: 0,
      price: null,
      salt: null,
      total_kcal: null,
      water: null,
      choline: Quantity(
        Interval.withPowerOfTen(
          getCholineRDIMin_mg(),
          getCholineRDIMax_mg(),
          -3,
        ),
        null,
      ),
      vitamins: Vitamins(
        a: Quantity(
          Interval.withPowerOfTen(getA_RDIMin_mcg(), getA_RDIMax_mcg(), -6),
          null,
        ),
        c: Quantity(
          Interval.withPowerOfTen(getCMin_RDI_mg(), getCMax_RDI_mg(), -3),
          null,
        ),
        d: Quantity(
          Interval.withPowerOfTen(getDMin_RDI_mcg(), getDMax_RDI_mcg(), -6),
          null,
        ),
        e: Quantity(
          Interval.withPowerOfTen(getE_Min_mg(), getE_Max_mg(), -3),
          null,
        ),
        k: Quantity(
          Interval.withPowerOfTen(getK_Min_mcg(), double.infinity, -6),
          null,
        ),
        b1: Quantity(
          Interval.withPowerOfTen(getB1_Min_mg(), double.infinity, -3),
          null,
        ),
        b2: Quantity(
          Interval.withPowerOfTen(getB2_Min_mg(), double.infinity, -3),
          null,
        ),
        b3: Quantity(
          Interval.withPowerOfTen(getB3_Min_mg(), getB3_Max_mg(), -3),
          null,
        ),
        b6: Quantity(
          Interval.withPowerOfTen(getB6_Min_mg(), getB6_Max_mg(), -3),
          null,
        ),
        folate: Quantity(
          Interval.withPowerOfTen(getFolateMinMcg(), getFolateMaxMcg(), -6),
          null,
        ),
        b12: Quantity(
          Interval.withPowerOfTen(getB12_Min_mcg(), double.infinity, -6),
          null,
        ),
        b5: Quantity(
          Interval.withPowerOfTen(getB5_Min_mg(), double.infinity, -3),
          null,
        ),
        b7: Quantity(
          Interval.withPowerOfTen(getB7_Min_mcg(), double.infinity, -6),
          null,
        ),
      ),
      minerals: Minerals(
        calcium: Quantity(
          Interval.withPowerOfTen(getCalciumMin_mg(), getCalciumMax_mg(), -3),
          null,
        ),
        chromium: Quantity(
          Interval.withPowerOfTen(getChromiumMin_mcg(), double.infinity, -6),
          null,
        ),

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
