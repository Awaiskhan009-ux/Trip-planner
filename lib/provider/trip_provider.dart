import 'package:flutter/material.dart';
import 'package:trip_app/modals/trip_model.dart';


class TripProvider extends ChangeNotifier {
  String tripName = '';
  TripType tripType = TripType.oneWay;

  List<TripSegment> segments = [
    TripSegment(from: '', to: '', date: DateTime.now())
  ];

  DateTime? returnDate;

  void setTripType(TripType type) {
    tripType = type;
    if (type == TripType.multiCity) {
      segments = [
        TripSegment(from: '', to: '', date: DateTime.now()),
        TripSegment(from: '', to: '', date: DateTime.now())
      ];
    } else {
      segments = [TripSegment(from: '', to: '', date: DateTime.now())];
    }
    returnDate = null;
    notifyListeners();
  }

  void updateSegment(int index, String from, String to, DateTime date) {
    segments[index] = TripSegment(from: from, to: to, date: date);
    notifyListeners();
  }

  void addSegment() {
    segments.add(TripSegment(from: '', to: '', date: DateTime.now()));
    notifyListeners();
  }

  bool validate(BuildContext context) {
    if (tripName.trim().isEmpty) {
      _showError(context, 'Trip Name required');
      return false;
    }

    for (var s in segments) {
      if (s.from.trim().isEmpty || s.to.trim().isEmpty) {
        _showError(context, 'Fields cannot be empty');
        return false;
      }
      if (s.from == s.to) {
        _showError(context, 'From & To cannot be same');
        return false;
      }
    }

    if (tripType == TripType.roundTrip) {
      if (returnDate == null) {
        _showError(context, 'Return Date required');
        return false;
      }
      if (returnDate!.isBefore(segments[0].date)) {
        _showError(context, 'Return date must be after departure');
        return false;
      }
    }

    if (tripType == TripType.multiCity && segments.length < 2) {
      _showError(context, 'Minimum 2 segments required');
      return false;
    }

    return true;
  }

  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}