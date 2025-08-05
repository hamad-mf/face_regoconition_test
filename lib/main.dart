import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
 // simple anon auth
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Live Location Sender',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LocationSender(),
    );
  }
}

class LocationSender extends StatefulWidget {
  @override
  _LocationSenderState createState() => _LocationSenderState();
}

class _LocationSenderState extends State<LocationSender> {
  Timer? _timer;
  String status = "Waiting...";

  @override
  void initState() {
    super.initState();
    _checkPermissionAndStart();
  }

  Future<void> _checkPermissionAndStart() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever ||
        permission == LocationPermission.denied) {
      setState(() {
        status = "Location permission denied.";
      });
      return;
    }

    _timer = Timer.periodic(Duration(seconds: 10), (_) => _sendLocation());
  }

  Future<void> _sendLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

     final docId = 'test_driver'; // or use deviceId, or a fixed string
    await FirebaseFirestore.instance
    .collection('locations')
    .doc(docId)
    .set({
  'lat': position.latitude,
  'lng': position.longitude,
  'timestamp': FieldValue.serverTimestamp(),
});

      setState(() {
        status = "Location sent at ${DateTime.now()}";
      });
    } catch (e) {
      setState(() {
        status = "Error: $e";
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Live Location Sender')),
      body: Center(child: Text(status)),
    );
  }
}
