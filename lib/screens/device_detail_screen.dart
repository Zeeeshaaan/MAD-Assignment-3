import 'package:flutter/material.dart';
import '../models/device.dart';

class DeviceDetailScreen extends StatefulWidget {
  final Device device;

  const DeviceDetailScreen({super.key, required this.device});

  @override
  State<DeviceDetailScreen> createState() => _DeviceDetailScreenState();
}

class _DeviceDetailScreenState extends State<DeviceDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.device.name)),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.devices, size: 120),

            const SizedBox(height: 20),

            SwitchListTile(
              title: const Text("Device Status"),
              value: widget.device.isOn,
              onChanged: (val) {
                setState(() => widget.device.isOn = val);
              },
            ),

            Text("Control: ${widget.device.value.toInt()}"),

            Slider(
              value: widget.device.value,
              min: 0,
              max: 100,
              onChanged: (val) {
                setState(() => widget.device.value = val);
              },
            ),
          ],
        ),
      ),
    );
  }
}
