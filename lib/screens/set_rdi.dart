import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/rdi.dart';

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
  GenderData? genderData;

  @override
  void initState() {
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
          Text("Gender"),
          RadioGroup(
            groupValue: genderData,
            onChanged: (newValue) {
              setState(() => genderData = newValue);
            },
            //TODO find a way to make it work without hard-coding the height
            child: SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: GenderData.values.length,
                itemBuilder: (context, index) {
                  String string_data;

                  switch (GenderData.values[index]) {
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

                  //TODO find a way to make it work without hard-coding the width
                  return SizedBox(
                    width: 300,
                    child: RadioListTile(
                      value: GenderData.values[index],
                      title: Text(string_data),
                    ),
                  );
                },
              ),
            ),
          ),

          Text("Age"),
          TextField(
            controller: ageController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
          ),

          Text(
            "Weight (in kg, optional, for protein minimum intake calculation)",
          ),
          TextField(
            controller: weightController,
            keyboardType: TextInputType.numberWithOptions(decimal: false),
          ),

          ElevatedButton(
            onPressed:
                double.tryParse(ageController.text) != null &&
                    genderData != null
                ? () {
                    widget.setNewRDI(
                      RDI(
                        double.parse(ageController.text),
                        genderData!,
                        int.tryParse(weightController.text),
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
