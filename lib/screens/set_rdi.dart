import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/rdi.dart';

const Map<String, double> WEIGHT_UNITS = {"kg": 1, "pounds": 0.4535924};

class SetRDIScreen extends StatefulWidget {
  const SetRDIScreen({super.key, required this.setNewRDI, this.oldRDI});

  final void Function(RDI? newRDI) setNewRDI;

  final RDI? oldRDI;

  @override
  State<SetRDIScreen> createState() => _SetRDIScreenState();
}

class _SetRDIScreenState extends State<SetRDIScreen> {
  TextEditingController ageController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  String weightUnit = "kg";
  GenderData? genderData;
  bool proneToKidneyStones = false;

  @override
  void initState() {
    if (widget.oldRDI != null) {
      final oldRDI = widget.oldRDI!;
      setState(() {
        ageController.text = oldRDI.age.toString();

        final unit_coef = WEIGHT_UNITS[oldRDI.preferredWeightUnit] ?? 1.0;

        weightUnit = oldRDI.preferredWeightUnit;

        if (oldRDI.weight != null) {
          weightController.text = (oldRDI.weight! / unit_coef).toString();
        }

        genderData = oldRDI.genderData;
        proneToKidneyStones = oldRDI.proneToKidneyStones;
      });
    }

    ageController.addListener(() {
      setState(() {});
    });
    weightController.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Set RDI"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DropdownButton(
            hint: Text("Gender"),
            value: genderData,
            items: GenderData.values.map((genderDataInner) {
              String string_data;

              switch (genderDataInner) {
                case .male:
                  string_data = "Male";
                  break;
                case .female:
                  string_data = "Female";
                  break;
                case .pregnantFemale:
                  string_data = "Pregnant female";
                  break;
                case .lactatingFemale:
                  string_data = "Lactating female";
                  break;
              }

              return DropdownMenuItem(
                value: genderDataInner,
                child: Text(string_data),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() => genderData = newValue);
            },
          ),

          TextField(
            controller: ageController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(hint: Text("Age in years")),
          ),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: weightController,
                  keyboardType: TextInputType.numberWithOptions(decimal: false),
                  decoration: InputDecoration(
                    hint: Text("Weight (optional, for protein RDI)"),
                  ),
                ),
              ),
              DropdownButton<String>(
                value: weightUnit,
                items: WEIGHT_UNITS.keys
                    .map(
                      (key) => DropdownMenuItem(value: key, child: Text(key)),
                    )
                    .toList(),
                onChanged: (newValue) {
                  if (newValue != null) {
                    setState(() => weightUnit = newValue);
                  }
                },
              ),
            ],
          ),

          CheckboxListTile(
            value: proneToKidneyStones,
            onChanged: (newValue) =>
                setState(() => proneToKidneyStones = newValue ?? false),
            title: Text("Prone to kidney stones"),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed:
                double.tryParse(ageController.text) != null &&
                    genderData != null
                ? () {
                    final weight = double.tryParse(weightController.text);

                    widget.setNewRDI(
                      RDI(
                        double.parse(ageController.text),
                        genderData!,
                        weight == null
                            ? null
                            : weight * WEIGHT_UNITS[weightUnit]!,
                        proneToKidneyStones,
                        preferredWeightUnit: weightUnit,
                      ),
                    );
                    Navigator.pop(context);
                  }
                : null,
            child: Text("OK"),
          ),

          ElevatedButton(
            onPressed: () {
              widget.setNewRDI(null);
            },
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.red),
            ),
            child: Text("Delete"),
          ),
        ],
      ),
    );
  }
}
