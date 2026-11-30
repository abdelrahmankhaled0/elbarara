String toArabicDigits(String s) {
  const String en = "0123456789";
  const String ar = "٠١٢٣٤٥٦٧٨٩";

  for (var i = 0; i < 10; i++) {
    s = s.replaceAll(en[i], ar[i]);
  }
  return s;
}
