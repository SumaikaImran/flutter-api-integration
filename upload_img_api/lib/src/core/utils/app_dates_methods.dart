class DateHandler{

 static int calculateTotalDays(String startDateStr, String endDateStr) {
  final startDate = DateTime.parse(
    _convertToIsoDate(startDateStr),
  );
  final endDate = DateTime.parse(
    _convertToIsoDate(endDateStr),
  );

  return endDate.difference(startDate).inDays + 1; // Include both dates
}

static String _convertToIsoDate(String dateStr) {
  // Converts '07 May 2025' to '2025-05-07'
  final parts = dateStr.split(' ');
  final day = parts[0].padLeft(2, '0');
  final month = _monthToNumber(parts[1]);
  final year = parts[2];
  return '$year-$month-$day';
}

static String _monthToNumber(String month) {
  const months = {
    'January': '01',
    'February': '02',
    'March': '03',
    'April': '04',
    'May': '05',
    'June': '06',
    'July': '07',
    'August': '08',
    'September': '09',
    'October': '10',
    'November': '11',
    'December': '12',
  };
  return months[month]!;
}

}