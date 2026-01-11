const Map<String, double> BASE_UNITS = {"g": 1, "oz": 28};

Map<String, double> getUnits(Map<String, double>? additionalUnits) {
  Map<String, double> new_map = additionalUnits ?? {};

  new_map.addAll(BASE_UNITS); //overwrite base units

  return new_map;
}
