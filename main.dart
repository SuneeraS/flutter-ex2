import 'package:flutter/material.dart';

// --- I. Entry Point ---
void main() {
  runApp(const MyApp());
}

// --- II. Main Application Widget ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Order Tracking Page',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Order Status: #100293',
            style: TextStyle(fontSize: 20, letterSpacing: 1.5),
          ),
          backgroundColor: Colors.indigo, 
        ),
        body: ListView(
          children: const [
            // Example Order Tracking Stages
            OrderItemTracker(
              stage: '1. Order Placed',
              details: 'Confirmed on Nov 5th, 10:30 AM.',
              icon: Icons.check_circle,
              iconColor: Colors.green, // Completed
            ),
            OrderItemTracker(
              stage: '2. Processing',
              details: 'Item is being prepared for shipment.',
              icon: Icons.autorenew,
              iconColor: Colors.orange, // Current stage
            ),
            OrderItemTracker(
              stage: '3. Shipped',
              details: 'Left facility. Tracking: XYZ123.',
              icon: Icons.local_shipping,
              iconColor: Colors.grey, // Pending
            ),
            OrderItemTracker(
              stage: '4. Out for Delivery',
              details: 'Estimated arrival: Nov 7th.',
              icon: Icons.delivery_dining,
              iconColor: Colors.grey, // Pending
            ),
            OrderItemTracker(
              stage: '5. Delivered',
              details: 'Signature required upon drop-off.',
              icon: Icons.home,
              iconColor: Colors.grey, // Pending
            ),
          ],
        ),
      ),
    );
  }
}

// --- III. Custom Order Item Tracker Widget (Fix applied here) ---
class OrderItemTracker extends StatelessWidget {
  final String stage;
  final String details;
  final IconData icon;
  final Color iconColor;

  const OrderItemTracker({
    super.key,
    required this.stage,
    required this.details,
    required this.icon,
    this.iconColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      
      // FIX: The 'side' property is now correctly nested inside RoundedRectangleBorder
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 0.5), 
      ),
      
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Icon(
              icon,
              size: 40,
              color: iconColor,
            ),
            const SizedBox(width: 15),
            
            // Text Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stage,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: iconColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    details,
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 12),
                  
                  // Action Button
                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Viewing details for: $stage')),
                      );
                    },
                    icon: const Icon(Icons.info_outline),
                    label: const Text('View Details'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
