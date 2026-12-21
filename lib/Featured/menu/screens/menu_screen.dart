import 'package:balancika_demo/Featured/ECommerce/screens/main_shell.dart';
import 'package:balancika_demo/Featured/menu/models/menu_item.dart';
import 'package:balancika_demo/Featured/menu/providers/menu_provider.dart';
import 'package:balancika_demo/Featured/menu/widgets/category_chips.dart';
import 'package:balancika_demo/Featured/menu/widgets/menu_card.dart';
import 'package:balancika_demo/Featured/menu/widgets/section_title.dart';
import 'package:material_ui/material_ui.dart';

class MenuScreenEcommerce extends StatefulWidget {
  const MenuScreenEcommerce({super.key});

  @override
  State<MenuScreenEcommerce> createState() => _MenuScreenEcommerceState();
}

class _MenuScreenEcommerceState extends State<MenuScreenEcommerce> {
  late final MenuProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = MenuProvider();
  }

  @override
  void dispose() {
    _provider.dispose();
    super.dispose();
  }

  void _navigateBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainShell()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF7F7F8),
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: _navigateBack,
            ),
            title: const Text('Menu', style: TextStyle(fontSize: 22)),
            actions: [
              IconButton(
                onPressed: _navigateBack,
                icon: const Icon(Icons.restaurant_menu),
                tooltip: 'Main Menu',
              ),
            ],
          ),
          body: _provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : _provider.errorMessage != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Could not load menu: ${_provider.errorMessage}',
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => _provider.load(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      children: [
                        const Divider(height: 1),
                        const SizedBox(height: 12),
                        CategoryChips(
                          categories: _provider.categories,
                          selectedId: _provider.selectedCategoryId,
                          onSelected: _provider.selectCategory,
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: _provider.groupedItems.isEmpty
                              ? const Center(
                                  child: Text('No menu items found.'),
                                )
                              : ListView(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    8,
                                    16,
                                    24,
                                  ),
                                  children: [
                                    for (final entry
                                        in _provider.groupedItems) ...[
                                      const SizedBox(height: 12),
                                      SectionTitle(title: entry.key.name),
                                      const SizedBox(height: 16),
                                      _buildGrid(entry.value),
                                    ],
                                  ],
                                ),
                        ),
                      ],
                    ),
        );
      },
    );
  }

  Widget _buildGrid(List<MenuItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        return MenuCard(item: items[index]);
      },
    );
  }
}
