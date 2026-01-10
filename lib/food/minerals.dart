import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/quantity_widget.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

const NON_HEME_IRON_ABSORPTION = Interval(0.02, 0.20);
const HEME_IRON_ABSORPTION = Interval(0.15, 0.35);

///Everything is in mg
class Minerals {
  Minerals({
    this.calcium,
    this.chromium,
    this.copper,
    this.iron,
    this.iodine,
    this.magnesium,
    this.manganese,
    this.phosphorus,
    this.potassium,
    this.selenium,
    this.sodium,
    this.zinc,
  });

  Map toJson() => {
    "calcium": calcium,
    "chromium": chromium,
    "copper": copper,
    "iron": iron,
    "iodine": iodine,
    "magnesium": magnesium,
    "manganese": manganese,
    "phosphorus": phosphorus,
    "potassium": potassium,
    "selenium": selenium,
    "sodium": sodium,
    "zinc": zinc,
  };

  factory Minerals.fromJson(Map map) {
    return Minerals(
      calcium: map["calcium"],
      chromium: map["chromium"],
      copper: map["copper"],
      iron: map["iron"],
      iodine: map["iodine"],
      magnesium: map["magnesium"],
      manganese: map["manganese"],
      phosphorus: map["phosphorus"],
      potassium: map["potassium"],
      selenium: map["selenium"],
      sodium: map["sodium"],
      zinc: map["zinc"],
    );
  }

  Quantity? calcium;
  Quantity? chromium;
  Quantity? copper;
  Quantity? iron;
  Quantity? iodine;
  Quantity? magnesium;
  Quantity? manganese;
  Quantity? phosphorus;
  Quantity? potassium;
  Quantity? selenium;
  Quantity? sodium;
  Quantity? zinc;

  Minerals times_scalar(double coef) {
    return Minerals(
      calcium: Quantity.times_scalar(calcium, coef),
      chromium: Quantity.times_scalar(chromium, coef),
      copper: Quantity.times_scalar(copper, coef),
      iron: Quantity.times_scalar(iron, coef),
      iodine: Quantity.times_scalar(iodine, coef),
      magnesium: Quantity.times_scalar(magnesium, coef),
      manganese: Quantity.times_scalar(manganese, coef),
      phosphorus: Quantity.times_scalar(phosphorus, coef),
      potassium: Quantity.times_scalar(potassium, coef),
      selenium: Quantity.times_scalar(selenium, coef),
      sodium: Quantity.times_scalar(sodium, coef),
      zinc: Quantity.times_scalar(zinc, coef),
    );
  }

  Minerals add(Minerals other) {
    return Minerals(
      calcium: Quantity.add(calcium, other.calcium),
      chromium: Quantity.add(chromium, other.chromium),
      copper: Quantity.add(copper, other.copper),
      iron: Quantity.add(iron, other.iron),
      iodine: Quantity.add(iodine, other.iodine),
      magnesium: Quantity.add(magnesium, other.magnesium),
      manganese: Quantity.add(manganese, other.manganese),
      phosphorus: Quantity.add(phosphorus, other.phosphorus),
      potassium: Quantity.add(potassium, other.potassium),
      selenium: Quantity.add(selenium, other.selenium),
      sodium: Quantity.add(sodium, other.sodium),
      zinc: Quantity.add(zinc, other.zinc),
    );
  }

  Widget getWidget(BuildContext context, Minerals? rdi) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Column(
        children: [
          Text("Minerals", style: Theme.of(context).textTheme.headlineMedium),
          QuantityWidget(
            name: "Calcium",
            quantity: calcium,
            unit: "g",
            rdiTarget: rdi?.calcium,
          ),
          QuantityWidget(
            name: "Chromium",
            quantity: chromium,
            unit: "g",
            rdiTarget: rdi?.chromium,
          ),
          QuantityWidget(
            name: "Copper",
            quantity: copper,
            unit: "g",
            rdiTarget: rdi?.copper,
          ),
          QuantityWidget(
            name: "Iron",
            quantity: iron,
            unit: "g",
            rdiTarget: rdi?.iron,
          ),
          QuantityWidget(
            name: "Iodine",
            quantity: iodine,
            unit: "g",
            rdiTarget: rdi?.iodine,
          ),
          QuantityWidget(
            name: "Magnesium",
            quantity: magnesium,
            unit: "g",
            rdiTarget: rdi?.magnesium,
          ),
          QuantityWidget(
            name: "Manganese",
            quantity: manganese,
            unit: "g",
            rdiTarget: rdi?.manganese,
          ),
          QuantityWidget(
            name: "Phosphorus",
            quantity: phosphorus,
            unit: "g",
            rdiTarget: rdi?.phosphorus,
          ),
          QuantityWidget(
            name: "Potassium",
            quantity: potassium,
            unit: "g",
            rdiTarget: rdi?.potassium,
          ),
          QuantityWidget(
            name: "Selenium",
            quantity: selenium,
            unit: "g",
            rdiTarget: rdi?.selenium,
          ),
          QuantityWidget(
            name: "Sodium",
            quantity: sodium,
            unit: "g",
            rdiTarget: rdi?.sodium,
          ),
          QuantityWidget(
            name: "Zinc",
            quantity: zinc,
            unit: "g",
            rdiTarget: rdi?.zinc,
          ),
        ],
      ),
    );
  }
}
