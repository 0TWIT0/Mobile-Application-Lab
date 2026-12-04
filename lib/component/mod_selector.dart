import "package:flutter/material.dart";

class ModItem {
  final String emotion;
  final Color color;

  const ModItem({
    required this.emotion,
    required this.color,
  });
}

class ModSelector extends StatefulWidget {
  const ModSelector({super.key});

  @override
  State<ModSelector> createState() => _ModSelectorState();
}

class _ModSelectorState extends State<ModSelector> {
  final List<ModItem> _mods = const [
    ModItem(emotion: "Happy", color: Colors.greenAccent),
    ModItem(emotion: "Sad", color: Colors.blueAccent),
    ModItem(emotion: "Angry", color: Colors.redAccent),
  ];
  
  int? _selectedIndex;

  void _selectMod(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _clearMod() {
    setState(() {
      _selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
     mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          "How are you feeling?",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: List.generate(_mods.length, (int index) {
            final ModItem mood = _mods[index];
            final bool isSelected = _selectedIndex == index;

            return GestureDetector(
              onTap: () => _selectMod(index),
              child: ChoiceChip(
                label: Text(mood.emotion),
                selected: isSelected,

                labelStyle: TextStyle(
                  color: isSelected ? Colors.black : Colors.black,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w900,
                ),
                side: BorderSide(
                  color: isSelected ? mood.color : Colors.grey,
                  width: isSelected ? 2.0 : 1.0,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        if (_selectedIndex != null) ...[
          TextButton(
            onPressed: _clearMod,
            child: const Text("Clear selection"),
          ),
        ] else
          const Text(
            "Tap a mood to select it",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
      ],
    );
  }
}

