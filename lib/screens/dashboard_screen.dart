import 'package:flutter/material.dart';
import '../models/device.dart';
import '../widgets/device_card.dart';
import 'device_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Device> devices = [
    Device(name: "Light", type: "Light", room: "Living Room"),
    Device(name: "Fan", type: "Fan", room: "Bedroom"),
  ];

  void addDevice() {
    TextEditingController nameController = TextEditingController();

    String selectedType = "Light";
    String selectedRoom = "Living Room";

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState2) {
            return AlertDialog(
              title: const Text("Add Device"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Device Name"),
                  ),

                  // Device Type Dropdown
                  DropdownButton<String>(
                    value: selectedType,
                    items: ["Light", "Fan", "AC", "Camera"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {
                      setState2(() {
                        selectedType = val!;
                      });
                    },
                  ),

                  // Room Dropdown
                  DropdownButton<String>(
                    value: selectedRoom,
                    items: ["Living Room", "Bedroom", "Kitchen", "Garage"]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {
                      setState2(() {
                        selectedRoom = val!;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  child: const Text("Add"),
                  onPressed: () {
                    if (nameController.text.isNotEmpty) {
                      setState(() {
                        devices.add(
                          Device(
                            name: nameController.text,
                            type: selectedType,
                            room: selectedRoom,
                          ),
                        );
                      });
                    }
                    Navigator.pop(context);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Home Dashboard"),
        leading: const Icon(Icons.menu),
        actions: const [
          Icon(Icons.home, size: 28),
          SizedBox(width: 12),
        ],
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: devices.length,
        itemBuilder: (context, index) {
          return DeviceCard(
            device: devices[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => DeviceDetailScreen(device: devices[index])),
              ).then((_) => setState(() {}));
            },
            onToggle: (val) {
              setState(() => devices[index].isOn = val);
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addDevice,
        child: const Icon(Icons.add),
      ),
    );
  }
}
