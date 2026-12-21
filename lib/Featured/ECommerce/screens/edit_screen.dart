import 'package:material_ui/material_ui.dart';

class EditAddressScreen extends StatefulWidget {
  const EditAddressScreen({super.key});

  @override
  State<EditAddressScreen> createState() => _EditAddressScreenState();
}

class _EditAddressScreenState extends State<EditAddressScreen> {
  int selectedType = 0; // 0 = Home, 1 = Office, 2 = Other
  bool isDefault = true;
  final streetController = TextEditingController(text: 'St 240, House #42');
  final districtController = TextEditingController(
    text: 'Daun Penh, Phnom Penh',
  );
  final instructionController = TextEditingController(
    text: 'Leave at reception desk',
  );

  static const orange = Color(0xFFD93B0A);
  static const darkBrown = Color(0xFF2B1A0E);
  static const cardColor = Color(0xFFF7F1E8);
  static const fieldColor = Color(0xFFF0E8DC);

  @override
  void dispose() {
    streetController.dispose();
    districtController.dispose();
    instructionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFE7DC),
      body: SafeArea(
        child: Column(
          children: [
            // ---------- Header ----------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  _circleButton(Icons.arrow_back, () => Navigator.pop(context)),
                  const Expanded(
                    child: Text(
                      'Edit address',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: darkBrown,
                      ),
                    ),
                  ),
                  _circleButton(Icons.delete_outline, () {}),
                ],
              ),
            ),

            // ---------- Content ----------
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMapCard(),
                    const SizedBox(height: 16),
                    const Text(
                      'Save as',
                      style: TextStyle(
                        fontSize: 14,
                        color: darkBrown,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildSaveAsChips(),
                    const SizedBox(height: 16),
                    _buildDetailsCard(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // ---------- Save button ----------
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Address saved!')),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Save address',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: darkBrown, size: 22),
      ),
    );
  }

  // ---------- Map placeholder ----------
  Widget _buildMapCard() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: const Color(0xFFEFE4D4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Fake map blocks
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: _mapBlock()),
                          const SizedBox(width: 40),
                          Expanded(child: _mapBlock()),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: _mapBlock()),
                          const SizedBox(width: 40),
                          Expanded(child: _mapBlock()),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Pin
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: orange,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            // Adjust pin button
            Positioned(
              bottom: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.gps_fixed, color: orange, size: 16),
                    SizedBox(width: 6),
                    Text(
                      'Adjust pin',
                      style: TextStyle(
                        color: orange,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapBlock() => Container(
    decoration: BoxDecoration(
      color: const Color(0xFFE3D5C0),
      borderRadius: BorderRadius.circular(12),
    ),
  );

  // ---------- Save as chips ----------
  Widget _buildSaveAsChips() {
    final items = [
      (Icons.home, 'Home'),
      (Icons.work_outline, 'Office'),
      (Icons.bookmark_border, 'Other'),
    ];
    return Row(
      children: List.generate(items.length, (i) {
        final selected = selectedType == i;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => selectedType = i),
            child: Container(
              margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: selected ? darkBrown : Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    items[i].$1,
                    size: 18,
                    color: selected ? Colors.white : darkBrown,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    items[i].$2,
                    style: TextStyle(
                      color: selected ? Colors.white : darkBrown,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // Detail Card
  Widget _buildDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Street & house number',
            style: TextStyle(fontWeight: FontWeight.bold, color: darkBrown),
          ),
          const SizedBox(height: 8),
          _textField(streetController),
          const SizedBox(height: 16),
          const Text(
            'District & city',
            style: TextStyle(fontWeight: FontWeight.bold, color: darkBrown),
          ),
          const SizedBox(height: 8),
          _textField(districtController),
          const SizedBox(height: 16),
          const Text(
            'Delivery instructions',
            style: TextStyle(fontWeight: FontWeight.bold, color: darkBrown),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: instructionController,
            maxLines: 3,
            style: const TextStyle(color: darkBrown),
            decoration: _inputDecoration(),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Leave at reception', 'Call on arrival', 'Meet at gate']
                .map(
                  (label) => GestureDetector(
                    onTap: () {
                      instructionController.text = label;
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: fieldColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        label,
                        style: const TextStyle(fontSize: 13, color: darkBrown),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const Divider(height: 32),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Set as default address',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: darkBrown,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Use automatically on future orders',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Switch(
                value: isDefault,
                activeTrackColor: orange,
                onChanged: (v) => setState(() => isDefault = v),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _textField(TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: darkBrown),
      decoration: _inputDecoration(),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: fieldColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}
