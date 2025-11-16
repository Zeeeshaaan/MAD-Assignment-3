import 'package:flutter/material.dart';
import '../models/device.dart';

class DeviceCard extends StatelessWidget {
  final Device device;
  final VoidCallback onTap;
  final Function(bool)? onToggle;

  const DeviceCard({
    super.key,
    required this.device,
    required this.onTap,
    this.onToggle,
  });

  IconData getDeviceIcon() {
    switch (device.type) {
      case "Fan":
        return Icons.air; // fan-like icon
      case "AC":
        return Icons.ac_unit;
      case "Camera":
        return Icons.videocam;
      default:
        return Icons.lightbulb;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: device.isOn ? Colors.blue.shade100 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(getDeviceIcon(), size: 40),

            const SizedBox(height: 10),

            Text(
              "${device.room} - ${device.name}",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Switch(
              value: device.isOn,
              onChanged: onToggle,
            ),

            Text(device.isOn ? "ON" : "OFF"),
          ],
        ),
      ),
    );
  }
}
