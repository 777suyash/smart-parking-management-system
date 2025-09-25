import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:parking/parking_pass_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _vehicleController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();

  int _calculatedFee = 0;

  /// Fee Calculation: ₹20 for first 60 minutes, then ₹10 for each extra 30 mins
  void _calculateFee(String durationText) {
    int minutes = int.tryParse(durationText) ?? 0;
    int fee = 0;

    if (minutes > 0) {
      fee = 20; // base fee for first hour (60 min)

      if (minutes > 60) {
        int extraMinutes = minutes - 60;
        int extraSlots = (extraMinutes / 30).ceil(); // round up
        fee += extraSlots * 10;
      }
    }

    setState(() {
      _calculatedFee = fee;
    });
  }

Future<void> _submitBooking() async {
  if (_formKey.currentState!.validate()) {
    DocumentReference bookingRef =
        await FirebaseFirestore.instance.collection('bookings').add({
      "name": _nameController.text,
      "vehicle": _vehicleController.text,
      "duration_minutes": int.parse(_durationController.text),
      "fee": _calculatedFee,
      "timestamp": FieldValue.serverTimestamp(),
    });

    // Navigate to Parking Pass Screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ParkingPassScreen(
           bookingId: bookingRef.id,
          name: _nameController.text,
          vehicle: _vehicleController.text,
          durationMinutes: int.parse(_durationController.text),
          fee: _calculatedFee,
        ),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Details"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Name"),
                validator: (value) =>
                    value!.isEmpty ? "Enter your name" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _vehicleController,
                decoration: const InputDecoration(labelText: "Vehicle Number"),
                validator: (value) =>
                    value!.isEmpty ? "Enter vehicle number" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _durationController,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(labelText: "Duration (in minutes)"),
                validator: (value) =>
                    value!.isEmpty ? "Enter duration" : null,
                onChanged: _calculateFee,
              ),
              const SizedBox(height: 20),
              Text(
                "Calculated Fee: ₹$_calculatedFee",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitBooking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text(
                  "Confirm Booking",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
