import 'package:material_ui/material_ui.dart';
import 'package:balancika_demo/Featured/menu/models/menu_item.dart';

class DishDetail extends StatefulWidget {
  final MenuItem item;

  const DishDetail({super.key, required this.item});

  @override
  State<DishDetail> createState() => _DishDetailState();
}

class _DishDetailState extends State<DishDetail> {
  int _quantity = 1;
  bool _isFavorite = false;

  static const Color orange = Color(0xFFD93B0A);
  static const Color darkBrown = Color(0xFF2B1A0E);
  static const Color creamBg = Color(0xFFFAF6F0);
  static const Color cardColor = Colors.white;
  static const Color borderColor = Color(0xFFEDE5D8);
  static const Color chipBg = Color(0xFFF6EFE6);

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final double priceUsd = item.priceUsd ?? item.prices;
    final int priceKhr = item.priceKhr ?? (priceUsd * 4000).toInt();
    final double totalPriceUsd = priceUsd * _quantity;
    final String imageUrl = item.imageUrl ?? '';

    final List<String> ingredientList = item.ingredients.isNotEmpty
        ? item.ingredients
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList()
        : const ['Beef', 'Rice', 'Onion', 'Tomato', 'Lime', 'Black pepper'];

    final int prepMinutes =
        item.preparationTimes > 0 ? item.preparationTimes : 20;
    final int portionGrams =
        item.weightGrams > 0 ? item.weightGrams.toInt() : 450;
    final int spicyLvl = item.spicyLevels > 0 ? item.spicyLevels : 2;

    return Scaffold(
      backgroundColor: creamBg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---------- Image Card with Back & Favorite ----------
                    _buildImageCard(imageUrl),
                    const SizedBox(height: 16),

                    // ---------- Category & Available Pills ----------
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Category Pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF6E8DF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.rice_bowl,
                                size: 16,
                                color: Color(0xFF8D4F36),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                item.category.isNotEmpty
                                    ? item.category
                                    : 'Rice',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF8D4F36),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Available Pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5F4EA),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_circle,
                                size: 16,
                                color: Color(0xFF1E8E3E),
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Available now',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1E8E3E),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // ---------- Dish Title ----------
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: darkBrown,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // ---------- Price Row ----------
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '\$${priceUsd.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: orange,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFE7DC),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            '៛${_formatKhr(priceKhr)}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF6E5D52),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // ---------- 3 Stat Cards Row ----------
                    Row(
                      children: [
                        // Prep time
                        Expanded(
                          child: _statCard(
                            icon: Icons.access_time_filled_rounded,
                            iconColor: orange,
                            topText: '$prepMinutes mins',
                            bottomText: 'Prep time',
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Portion
                        Expanded(
                          child: _statCard(
                            icon: Icons.hourglass_bottom_rounded,
                            iconColor: darkBrown,
                            topText: '${portionGrams}g',
                            bottomText: 'Portion',
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Heat level
                        Expanded(
                          child: _statCard(
                            icon: Icons.local_fire_department_rounded,
                            iconColor: Colors.deepOrange,
                            topText: 'Spicy Lvl $spicyLvl',
                            bottomText: 'Heat level',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // ---------- Description Card ----------
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: darkBrown,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.description.isNotEmpty
                                ? item.description
                                : (item.subtitle ??
                                    'Stir-fried beef cubes on steamed rice with lime-pepper sauce.'),
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.5,
                              color: Color(0xFF6E5D52),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // ---------- Ingredients Card ----------
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Ingredients',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: darkBrown,
                                ),
                              ),
                              Text(
                                '${ingredientList.length} fresh items',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF8A7A6D),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: ingredientList.map((ing) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: chipBg,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  ing,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: darkBrown,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ---------- Bottom Action Bar ----------
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: borderColor)),
              ),
              child: Row(
                children: [
                  // Stepper Box
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: borderColor),
                    ),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            if (_quantity > 1) {
                              setState(() => _quantity--);
                            }
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF6EFE6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.remove,
                              size: 18,
                              color: darkBrown,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text(
                            '$_quantity',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: darkBrown,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => setState(() => _quantity++),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: orange,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Add to Cart Button
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '$_quantity × ${item.name} added to cart',
                              ),
                            ),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Add to cart',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '\$${totalPriceUsd.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(String imageUrl) {
    return Container(
      width: double.infinity,
      height: 320,
      decoration: BoxDecoration(
        color: const Color(0xFFE5DDD0),
        borderRadius: BorderRadius.circular(28),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            imageUrl.isEmpty
                ? _imagePlaceholder()
                : imageUrl.startsWith('http')
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => _imagePlaceholder(),
                      )
                    : Image.asset(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => _imagePlaceholder(),
                      ),
            // Floating Back Button
            Positioned(
              top: 16,
              left: 16,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: darkBrown,
                    size: 22,
                  ),
                ),
              ),
            ),
            // Floating Favorite Button
            Positioned(
              top: 16,
              right: 16,
              child: InkWell(
                onTap: () => setState(() => _isFavorite = !_isFavorite),
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? orange : darkBrown,
                    size: 22,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: const Color(0xFFDCD2C3),
      alignment: Alignment.center,
      child: const Text(
        'img',
        style: TextStyle(fontSize: 18, color: Color(0xFF8A7A6D)),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required Color iconColor,
    required String topText,
    required String bottomText,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(height: 8),
          Text(
            topText,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: darkBrown,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            bottomText,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF8A7A6D),
            ),
          ),
        ],
      ),
    );
  }

  String _formatKhr(int value) {
    return value.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
    );
  }
}
