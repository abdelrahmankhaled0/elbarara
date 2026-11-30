// الـ API بترجع الاتجاه بالإنجليزي (SE, NE...) فبنترجمه
String compassBearingName(String? bearing) {
  const names = {
    "N": "شمال",
    "NE": "شمال شرق",
    "E": "شرق",
    "SE": "جنوب شرق",
    "S": "جنوب",
    "SW": "جنوب غرب",
    "W": "غرب",
    "NW": "شمال غرب",
  };
  return names[bearing] ?? "";
}
