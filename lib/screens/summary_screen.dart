import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/trip_provider.dart';

class SummaryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<TripProvider>(context);

    return Scaffold(
      
      appBar: AppBar(
        title: Text("Summary ✈️"),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.card_travel),
                title: Text("Trip Name"),
                subtitle: Text(provider.tripName),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.flight),
                title: Text("Trip Type"),
                subtitle: Text(provider.tripType.name),
              ),
            ),
            SizedBox(height: 10),
            Text("Routes", style: TextStyle(fontWeight: FontWeight.bold)),
            ...provider.segments.map((s) => Card(
                  child: ListTile(
                    leading: Icon(Icons.flight_takeoff, color: Colors.blue),
                    title: Text("${s.from} → ${s.to}"),
                    subtitle: Text("Date: ${s.date.toString().split(' ')[0]}"),
                  ),
                )),
            if (provider.returnDate != null)
              Card(
                child: ListTile(
                  leading: Icon(Icons.flight_land, color: Colors.blue),
                  title: Text("Return Date"),
                  subtitle: Text(provider.returnDate.toString().split(' ')[0]),
                ),
              ),
          ],
        ),
      ),
    );
  }
}