import 'package:flutter/material.dart';
import 'package:pomo_timer/pages/Activepage.dart'; // Import your Activepage


// --- Cycle Definitions ---
class PomodoroCycle {
  final String name;
  final int pomodoros;
  final int workDurationSeconds;
  final int restDurationSeconds;

  const PomodoroCycle({
    required this.name,
    required this.pomodoros,
    required this.workDurationSeconds,
    required this.restDurationSeconds,
  });
}

final List<PomodoroCycle> cycles = [
  // Total cycles (pomodoros)
  // Work duration: 25 minutes (1500 seconds)
  // Rest duration: 5 minutes (300 seconds)
  const PomodoroCycle(name: 'Easy', pomodoros: 2, workDurationSeconds: 1500, restDurationSeconds: 300),
  const PomodoroCycle(name: 'Medium', pomodoros: 4, workDurationSeconds: 1500, restDurationSeconds: 300),
  const PomodoroCycle(name: 'Hard', pomodoros: 8, workDurationSeconds: 1500, restDurationSeconds: 300),
];


// --- Cycle Selection Screen ---
class CycleSelectionScreen extends StatefulWidget {
  const CycleSelectionScreen({super.key});

  @override
  State<CycleSelectionScreen> createState() => _CycleSelectionScreenState();
}

class _CycleSelectionScreenState extends State<CycleSelectionScreen> {
  // Use the name to track the selected cycle
  String _selectedCycleName = 'Easy';

  void _selectCycle(String cycleName) {
    setState(() {
      _selectedCycleName = cycleName;
    });
  }

  void _startCycle() {
    // 1. Find the selected cycle object
    final selectedCycle = cycles.firstWhere((c) => c.name == _selectedCycleName);

    // 2. Navigate to Activepage and pass the parameters
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Activepage(
          totalCycles: selectedCycle.pomodoros,
          workDuration: selectedCycle.workDurationSeconds,
          restDuration: selectedCycle.restDurationSeconds,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine the descriptive text for the top header
    final headerText = cycles.firstWhere((c) => c.name == _selectedCycleName).name == 'Easy'
        ? 'Preset cycle selection (Easy)'
        : ''; // You can expand this logic if needed

    return Scaffold(
      appBar: AppBar(
        title: Text(
          headerText,
          style: const TextStyle(fontSize: 16, color: Color(0xFFAAAAAA)),
        ),
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // --- Select Your Cycle Header ---
            const Row(
              children: [
                Icon(Icons.arrow_back_ios, color: Color(0xFFE97E40)),
                SizedBox(width: 8),
                Text(
                  'Select Your Cycle',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE97E40),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // --- Cycle Selection List ---
            ...cycles.map((cycle) {
              bool isSelected = _selectedCycleName == cycle.name;
              return _CycleOption(
                name: cycle.name,
                pomodoros: cycle.pomodoros,
                isDefault: cycle.name == 'Medium',
                isSelected: isSelected,
                onTap: () => _selectCycle(cycle.name),
              );
            }).toList(),

            const Spacer(),

            // --- Start Cycle Button ---
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 60.0),
                // --- MODIFIED BUTTON HANDLER ---
                child: _PixelArtButton(
                  text: 'Start Cycle',
                  onPressed: _startCycle, // Calls the navigation function
                ),
                // ------------------------------
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Helper Widgets (Unchanged from previous response) ---

class _CycleOption extends StatelessWidget {
  final String name;
  final int pomodoros;
  final bool isDefault;
  final bool isSelected;
  final VoidCallback onTap;

  const _CycleOption({
    required this.name,
    required this.pomodoros,
    required this.isDefault,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // ... (unchanged implementation of _CycleOption)
    TextStyle nameStyle = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: isSelected ? const Color(0xFFE97E40) : Colors.black,
    );

    TextStyle pomodoroStyle = TextStyle(
      fontSize: 18,
      color: isSelected ? const Color(0xFFE97E40) : Colors.black54,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        decoration: isSelected
            ? BoxDecoration(
          color: const Color(0x33F4A560),
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: const Color(0xFFE97E40), width: 1.0),
        )
            : null,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: [
                Text(
                  name,
                  style: nameStyle,
                ),
                if (isDefault)
                  const Text(
                    ' ()',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black54,
                    ),
                  ),
              ],
            ),
            Text(
              '$pomodoros Pomodoros',
              style: pomodoroStyle,
            ),
          ],
        ),
      ),
    );
  }
}

class _PixelArtButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const _PixelArtButton({
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // ... (unchanged implementation of _PixelArtButton)
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF09A5A),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black, width: 2),
          boxShadow: const [
            BoxShadow(
              color: Colors.black,
              offset: Offset(4, 4),
              blurRadius: 0,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}