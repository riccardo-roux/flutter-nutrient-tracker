import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/interval_widget.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

class Carbs {
  Carbs({this.total, this.fibers, this.net, this.starch, required this.sugars});

  static const double CALORIES_PER_G = 4;

  Map toJson() => {
    "total": total,
    "fibers": fibers,
    "net": net,
    "starch": starch,
    "sugars": sugars,
  };

  factory Carbs.fromJson(Map map) {
    return Carbs(
      total: map["total"],
      fibers: map["fibers"],
      net: map["net"],
      starch: map["starch"],
      sugars: map["sugars"],
    );
  }

  Interval? total;
  Interval? fibers;
  Interval? net;
  Interval? starch;
  Sugars sugars;

  Interval? get_kcal() {
    Interval real_carbs;

    if (net != null) {
      real_carbs = net!;
    } else {
      if (total == null) return null;

      real_carbs = total!;

      if (fibers != null) {
        real_carbs = Interval.sub(real_carbs, fibers)!;
      }

      if (starch != null) {
        real_carbs = Interval.sub(real_carbs, starch)!;
      }
    }

    return Interval.times_scalar(real_carbs, CALORIES_PER_G);
  }

  Carbs times_scalar(double coef) {
    return Carbs(
      total: Interval.times_scalar(total, coef),
      fibers: Interval.times_scalar(fibers, coef),
      net: Interval.times_scalar(net, coef),
      starch: Interval.times_scalar(starch, coef),
      sugars: sugars.times_scalar(coef),
    );
  }

  Carbs add(Carbs other) {
    return Carbs(
      total: Interval.add(total, other.total),
      fibers: Interval.add(fibers, other.fibers),
      net: Interval.add(net, other.net),
      starch: Interval.add(starch, other.starch),
      sugars: sugars.add(other.sugars),
    );
  }

  Widget getWidget(BuildContext context, Carbs? rdi) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Column(
        children: [
          Text(
            "Carbohydrates",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          IntervalWidget(name: "Total", interval: total, unit: "g"),
          IntervalWidget(
            name: "Fibers",
            interval: fibers,
            unit: "g",
            rdiTarget: rdi?.fibers,
          ),
          IntervalWidget(name: "Net carbs", interval: net, unit: "g"),
          IntervalWidget(name: "Starch", interval: starch, unit: "g"),
          sugars.getWidget(context),
        ],
      ),
    );
  }
}
