import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_app/modals/trip_model.dart';
import '../provider/trip_provider.dart';
import 'summary_screen.dart';

class TripFormScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<TripProvider>(context);

    return Scaffold(
      
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text("Trip Planner ✈️"),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  // Trip Name
                  TextField(
                    decoration: InputDecoration(
                        labelText: "Trip Name", border: OutlineInputBorder()),
                    onChanged: (val) => provider.tripName = val,
                  ),
                  SizedBox(height: 16),
                  // Trip Type
                  Wrap(
                    spacing: 10,
                    children: TripType.values.map((type) {
                      return ChoiceChip(
                        label: Text(type.name),
                        selected: provider.tripType == type,
                        onSelected: (_) => provider.setTripType(type),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 16),
                  
                  ...provider.segments.asMap().entries.map((entry) {
                    int i = entry.key;
                    var seg = entry.value;
                    return Container(
                      margin: EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(blurRadius: 5, color: Colors.grey.shade300)
                          ]),
                      child: Column(
                        children: [
                          Text("Segment ${i + 1}", style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 10),
                          TextField(
                            decoration: InputDecoration(labelText: "From", border: OutlineInputBorder()),
                            onChanged: (val) => provider.updateSegment(i, val, seg.to, seg.date),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            decoration: InputDecoration(labelText: "To", border: OutlineInputBorder()),
                            onChanged: (val) => provider.updateSegment(i, seg.from, val, seg.date),
                          ),
                          SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: () async {
                              DateTime? picked = await showDatePicker(
                                context: context,
                                initialDate: seg.date,
                                firstDate: DateTime.now(),
                                lastDate: DateTime(2030),
                              );
                              if (picked != null) provider.updateSegment(i, seg.from, seg.to, picked);
                            },
                            icon: Icon(Icons.date_range),
                            label: Text("Select Departure Date"),
                          ),
                        ],
                      ),
                    );
                  }),
                  
                  if (provider.tripType == TripType.multiCity)
                    ElevatedButton(
                      onPressed: provider.addSegment,
                      child: Text("Add Segment"),
                    ),
                  SizedBox(height: 16),
                  // Round Trip Return Date
                  if (provider.tripType == TripType.roundTrip)
                    ElevatedButton.icon(
                      onPressed: () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: provider.returnDate ?? DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) {
                          provider.returnDate = picked;
                          provider.notifyListeners();
                        }
                      },
                      icon: Icon(Icons.flight_land),
                      label: Text("Select Return Date"),
                    ),
                  SizedBox(height: 20),
                  // Submit
                  ElevatedButton(
                    onPressed: () {
                      if (provider.validate(context)) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SummaryScreen()),
                        );
                      }
                    },
                    child: Text("Submit"),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}