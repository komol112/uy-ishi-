import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Platform Channel Demo',
      home: VolumeVibrationPage(),
    );
  }
}

class VolumeVibrationPage extends StatefulWidget {
  const VolumeVibrationPage({super.key});

  @override
  _VolumeVibrationPageState createState() => _VolumeVibrationPageState();
}

class _VolumeVibrationPageState extends State<VolumeVibrationPage> {
  static const platform = MethodChannel('com.example.device');

  String _volumeLevel = 'Unknown';

  Future<void> _getVolumeLevel() async {
    try {
      final int result = await platform.invokeMethod('getVolumeLevel');
      setState(() {
        _volumeLevel = 'Current Volume Level: $result';
      });
    } on PlatformException catch (e) {
      setState(() {
        _volumeLevel = "Failed to get volume: '${e.message}'.";
      });
    }
  }

  Future<void> _vibrateDevice() async {
    try {
      await platform.invokeMethod('vibrate');
    } on PlatformException catch (e) {
      print("Failed to vibrate: '${e.message}'.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Volume & Vibration")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_volumeLevel, style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _getVolumeLevel,
              child: Text("Get Volume Level"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _vibrateDevice,
              child: Text("Vibrate Device"),
            ),
          ],
        ),
      ),
    );
  }
}
