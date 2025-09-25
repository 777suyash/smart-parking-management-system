import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ParkingPassScreen extends StatelessWidget {
  final String bookingId;
  final String name;
  final String vehicle;
  final int durationMinutes;
  final int fee;

  const ParkingPassScreen({
    super.key,
    required this.bookingId,
    required this.name,
    required this.vehicle,
    required this.durationMinutes,
    required this.fee,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parking Pass"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Smart Parking Pass",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),

                  /// QR Code with bookingId
                  QrImageView(
                    data: bookingId,
                    version: QrVersions.auto,
                    size: 200.0,
                  ),

                  const SizedBox(height: 16),

                  /// Booking Details
                  Text("Booking ID: $bookingId",
                      style: const TextStyle(fontSize: 14, color: Colors.grey)),

                  const SizedBox(height: 12),
                  Text("Name: $name",
                      style:
                          const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                  Text("Vehicle: $vehicle",
                      style:
                          const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                  Text("Duration: $durationMinutes min",
                      style:
                          const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                  Text("Fee: ₹$fee",
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green)),

                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context); // back to previous screen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.check_circle, color: Colors.white),
                    label: const Text(
                      "Done",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
