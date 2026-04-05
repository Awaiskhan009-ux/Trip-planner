enum TripType { oneWay, roundTrip, multiCity }

class TripSegment {
  String from;
  String to;
  DateTime date;

  TripSegment({
    required this.from,
    required this.to,
    required this.date,
  });
}

class Trip {
  String tripName;
  TripType tripType;
  List<TripSegment> segments;
  DateTime? returnDate;

  Trip({
    required this.tripName,
    required this.tripType,
    required this.segments,
    this.returnDate,
  });
}