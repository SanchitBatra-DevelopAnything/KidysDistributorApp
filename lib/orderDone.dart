
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class OrderPlaced extends StatefulWidget {
  const OrderPlaced({Key? key}) : super(key: key);

  @override
  State<OrderPlaced> createState() => _OrderPlacedState();
}

class _OrderPlacedState extends State<OrderPlaced> {
  late final AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();

    // Initialize audio player
    _audioPlayer = AudioPlayer();

    // Play order confirmation sound
    _playOrderSound();

    // Navigate to categories after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/categories');
    });
  }

  Future<void> _playOrderSound() async {
    try {
      await _audioPlayer.play(
        AssetSource('orderDone.mp3'),
      );
    } catch (e) {
      debugPrint('Error playing order confirmation sound: $e');
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 200,
              width: 300,
              child: Image.asset('assets/order-done.gif'),
            ),
            const SizedBox(height: 10),
            const Text(
              "ORDER PLACED SUCCESSFULLY!",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
