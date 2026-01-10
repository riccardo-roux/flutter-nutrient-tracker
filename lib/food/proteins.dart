import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/interval_widget.dart';
import 'package:flutter_nutrient_tracker/components/quantity_widget.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

class Proteins {
  Proteins({
    this.total,
    this.cystine,
    this.histidine,
    this.isoleucine,
    this.leucine,
    this.lysine,
    this.methionine,
    this.phenylalanine,
    this.threonine,
    this.tryptophan,
    this.tyrosine,
    this.valine,
  });

  static const double CALORIES_PER_G = 4;

  Map toJson() => {
    "total": total,
    "cystine": cystine,
    "histidine": histidine,
    "isoleucine": isoleucine,
    "leucine": leucine,
    "lysine": lysine,
    "methionine": methionine,
    "phenylalanine": phenylalanine,
    "threonine": threonine,
    "tryptophan": tryptophan,
    "tyrosine": tyrosine,
    "valine": valine,
  };

  factory Proteins.fromJson(Map map) {
    return Proteins(
      total: map["total"],
      cystine: map["cystine"],
      histidine: map["histidine"],
      isoleucine: map["isoleucine"],
      leucine: map["leucine"],
      lysine: map["lysine"],
      methionine: map["methionine"],
      phenylalanine: map["phenylalanine"],
      threonine: map["threonine"],
      tryptophan: map["tryptophan"],
      tyrosine: map["tyrosine"],
      valine: map["valine"],
    );
  }

  Quantity? total;

  Interval? cystine;
  Interval? histidine;
  Interval? isoleucine;
  Interval? leucine;
  Interval? lysine;
  Interval? methionine;
  Interval? phenylalanine;
  Interval? threonine;
  Interval? tryptophan;
  Interval? tyrosine;
  Interval? valine;

  Interval? get_kcal() {
    return Interval.times_scalar(total?.raw(), CALORIES_PER_G);
  }

  Proteins times_scalar(double coef) {
    return Proteins(
      total: Quantity.times_scalar(total, coef),
      cystine: Interval.times_scalar(cystine, coef),
      histidine: Interval.times_scalar(histidine, coef),
      isoleucine: Interval.times_scalar(isoleucine, coef),
      leucine: Interval.times_scalar(leucine, coef),
      lysine: Interval.times_scalar(lysine, coef),
      methionine: Interval.times_scalar(methionine, coef),
      phenylalanine: Interval.times_scalar(phenylalanine, coef),
      threonine: Interval.times_scalar(threonine, coef),
      tryptophan: Interval.times_scalar(tryptophan, coef),
      tyrosine: Interval.times_scalar(tyrosine, coef),
      valine: Interval.times_scalar(valine, coef),
    );
  }

  Proteins add(Proteins other) {
    return Proteins(
      total: Quantity.add(total, other.total),
      cystine: Interval.add(cystine, other.cystine),
      histidine: Interval.add(histidine, other.histidine),
      isoleucine: Interval.add(isoleucine, other.isoleucine),
      leucine: Interval.add(leucine, other.leucine),
      lysine: Interval.add(lysine, other.lysine),
      methionine: Interval.add(methionine, other.methionine),
      phenylalanine: Interval.add(phenylalanine, other.phenylalanine),
      threonine: Interval.add(threonine, other.threonine),
      tryptophan: Interval.add(tryptophan, other.tryptophan),
      tyrosine: Interval.add(tyrosine, other.tyrosine),
      valine: Interval.add(valine, other.valine),
    );
  }

  Widget getWidget(BuildContext context, Proteins? rdi) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Column(
        children: [
          Text("Proteins", style: Theme.of(context).textTheme.headlineMedium),
          QuantityWidget(
            name: "Total",
            quantity: total,
            unit: "g",
            rdiTarget: rdi?.total,
          ),
          IntervalWidget(
            name: "Cystine",
            interval: cystine,
            unit: "g",
            rdiTarget: rdi?.cystine,
          ),
          IntervalWidget(
            name: "Histidine",
            interval: histidine,
            unit: "g",
            rdiTarget: rdi?.histidine,
          ),
          IntervalWidget(
            name: "Isoleucine",
            interval: isoleucine,
            unit: "g",
            rdiTarget: rdi?.isoleucine,
          ),
          IntervalWidget(
            name: "Leucine",
            interval: leucine,
            unit: "g",
            rdiTarget: rdi?.leucine,
          ),
          IntervalWidget(
            name: "Lysine",
            interval: lysine,
            unit: "g",
            rdiTarget: rdi?.lysine,
          ),
          IntervalWidget(
            name: "Methionine",
            interval: methionine,
            unit: "g",
            rdiTarget: rdi?.methionine,
          ),
          IntervalWidget(
            name: "Phenylalanine",
            interval: phenylalanine,
            unit: "g",
            rdiTarget: rdi?.phenylalanine,
          ),
          IntervalWidget(
            name: "Threonine",
            interval: threonine,
            unit: "g",
            rdiTarget: rdi?.threonine,
          ),
          IntervalWidget(
            name: "Tryptophan",
            interval: tryptophan,
            unit: "g",
            rdiTarget: rdi?.tryptophan,
          ),
          IntervalWidget(
            name: "Tyrosine",
            interval: tyrosine,
            unit: "g",
            rdiTarget: rdi?.tyrosine,
          ),
          IntervalWidget(
            name: "Valine",
            interval: valine,
            unit: "g",
            rdiTarget: rdi?.valine,
          ),
        ],
      ),
    );
  }
}
