import 'package:flutter/material.dart';
import 'package:volume_controller/volume_controller.dart';

void main() {
  runApp(const MyApp());
}

/// 🔹 ROOT APP
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Volume Control App',
      theme: ThemeData(
        primaryColor: const Color.from(
          alpha: 1,
          red: 0.404,
          green: 0.227,
          blue: 0.718,
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 119, 138, 245),
      ),
      home: const FirstPage(),
    );
  }
}

/// 🔹 FIRST PAGE
class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SecondPage()),
            );
          },
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: const SizedBox(
              width: 160,
              height: 160,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.volume_up, size: 70, color: Colors.deepPurple),
                  SizedBox(height: 10),
                  Text(
                    "Volume",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔹 SECOND PAGE (WITH SLIDER + BUTTONS)
class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  double volume = 0.5;

  @override
  void initState() {
    super.initState();

    /// Best possible for Vivo
    VolumeController().showSystemUI = true;

    /// Get current volume
    VolumeController().getVolume().then((value) {
      setState(() => volume = value);
    });

    /// Listen volume change (hardware buttons)
    VolumeController().listener((value) {
      setState(() => volume = value);
    });
  }

  /// ➕ Volume up
  void volumeUp() {
    volume = (volume + 0.1).clamp(0.0, 1.0);
    VolumeController().setVolume(volume);
    setState(() {});
  }

  /// ➖ Volume down
  void volumeDown() {
    volume = (volume - 0.1).clamp(0.0, 1.0);
    VolumeController().setVolume(volume);
    setState(() {});
  }

  /// 🎚️ Slider change
  void onSliderChange(double value) {
    volume = value;
    VolumeController().setVolume(volume);
    setState(() {});
  }

  @override
  void dispose() {
    VolumeController().removeListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(223, 253, 251, 253),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 159, 131, 250),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Volume Control",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Container(
          width: 250,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.deepPurple, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 30,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.volume_up, size: 70, color: Colors.deepPurple),
              const SizedBox(height: 10),

              Text(
                "Volume : ${(volume * 100).round()}%",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// 🎚️ SLIDER
              Slider(
                value: volume,
                min: 0.0,
                max: 1.0,
                divisions: 10,
                activeColor: const Color.fromARGB(255, 9, 8, 9),
                inactiveColor: const Color.fromARGB(
                  255,
                  166,
                  139,
                  241,
                ).withOpacity(0.3),
                onChanged: onSliderChange,
              ),

              const SizedBox(height: 15),

              /// ➕ ➖ BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: volumeDown,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 87, 241, 130),
                      foregroundColor: Colors.black,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(18),
                    ),
                    child: const Icon(Icons.remove, size: 30),
                  ),
                  ElevatedButton(
                    onPressed: volumeUp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 243, 57, 57),
                      foregroundColor: Colors.black,
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(18),
                    ),
                    child: const Icon(Icons.add, size: 30),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
