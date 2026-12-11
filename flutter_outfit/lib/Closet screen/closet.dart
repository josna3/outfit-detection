
import 'package:flutter/material.dart';
import 'package:flutter_outfit/navigation/main_navigation.dart';


class Clothing {
  String name;
  String category;
  String color;
  bool favorite;

  Clothing({
    required this.name,
    required this.category,
    required this.color,
    this.favorite = false,
  });
}

class ClosetPage extends StatefulWidget {
  const ClosetPage({
    super.key,
    this.showBottomNav = true,
    this.onTabSelected,
  });

  final bool showBottomNav;
  final ValueChanged<int>? onTabSelected;

  @override
  State<ClosetPage> createState() => _ClosetPageState();
}

class _ClosetPageState extends State<ClosetPage> {
  final Color green = const Color(0xFF244936);

  int selectedIndex = 2;
  String selectedCategory = 'All';
  String searchText = '';

  final TextEditingController searchController =
      TextEditingController();

  final List<String> categories = [
    'All',
    'Tops',
    'Bottoms',
    'Dresses',
    'Footwear',
    'Outerwear',
  ];

  final List<Clothing> clothes = [
    Clothing(
      name: 'White Casual Shirt',
      category: 'Tops',
      color: 'White',
    ),
    Clothing(
      name: 'Green Jacket',
      category: 'Outerwear',
      color: 'Green',
    ),
    Clothing(
      name: 'Blue Jeans',
      category: 'Bottoms',
      color: 'Blue',
    ),
    Clothing(
      name: 'Black Dress',
      category: 'Dresses',
      color: 'Black',
    ),
    Clothing(
      name: 'Brown Shoes',
      category: 'Footwear',
      color: 'Brown',
    ),
    Clothing(
      name: 'Pink Top',
      category: 'Tops',
      color: 'Pink',
    ),
  ];

  List<Clothing> get filteredClothes {
    return clothes.where((item) {
      final categoryMatch =
          selectedCategory == 'All' ||
          item.category == selectedCategory;

      final searchMatch =
          item.name.toLowerCase().contains(
            searchText.toLowerCase(),
          ) ||
          item.color.toLowerCase().contains(
            searchText.toLowerCase(),
          );

      return categoryMatch && searchMatch;
    }).toList();
  }

  void _navigateToTab(int index) {
    if (widget.onTabSelected != null) {
      widget.onTabSelected!(index);
      return;
    }
    if (index == selectedIndex) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MainNavigationScreen(initialIndex: index),
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void showClothingForm({Clothing? item}) {
    final nameController =
        TextEditingController(text: item?.name ?? '');

    final colorController =
        TextEditingController(text: item?.color ?? '');

    String category = item?.category ?? 'Tops';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, updateDialog) {
            return AlertDialog(
              title: Text(
                item == null ? 'Add New Clothes' : 'Edit Clothes',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Clothing Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: colorController,
                      decoration: const InputDecoration(
                        labelText: 'Color',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 15),
                    DropdownButtonFormField<String>(
                      value: category,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        border: OutlineInputBorder(),
                      ),
                      items: categories
                          .where((c) => c != 'All')
                          .map((c) => DropdownMenuItem(
                                value: c,
                                child: Text(c),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          updateDialog(() {
                            category = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (nameController.text.trim().isEmpty ||
                        colorController.text.trim().isEmpty) {
                      return;
                    }

                    setState(() {
                      if (item == null) {
                        clothes.add(
                          Clothing(
                            name: nameController.text.trim(),
                            category: category,
                            color: colorController.text.trim(),
                          ),
                        );
                      } else {
                        item.name = nameController.text.trim();
                        item.color = colorController.text.trim();
                        item.category = category;
                      }
                    });

                    Navigator.pop(context);
                    showMessage(
                      item == null
                          ? 'Clothes added successfully'
                          : 'Clothes updated successfully',
                    );
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void deleteClothing(Clothing item) {
    setState(() {
      clothes.remove(item);
    });
    showMessage('Clothes deleted');
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = filteredClothes;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F7F2),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MY CLOSET',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            Text(
              '${clothes.length} clothing items',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showMessage('Notifications'),
            icon: const Icon(Icons.notifications_none),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search
            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search your clothes...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    searchController.clear();
                    setState(() {
                      searchText = '';
                    });
                  },
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Category heading
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Category selection
            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final selected =
                      selectedCategory == category;

                  return Padding(
                    padding: const EdgeInsets.only(right: 9),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      selectedColor: green,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selected
                            ? Colors.white
                            : Colors.black87,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 22),

            // Closet heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'All Clothes',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => showClothingForm(),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Clothing grid
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Text('No clothes found'),
                    )
                  : GridView.builder(
                      itemCount: items.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 13,
                        mainAxisSpacing: 13,
                        childAspectRatio: 0.76,
                      ),
                      itemBuilder: (context, index) {
                        final item = items[index];

                        return GestureDetector(
                          onTap: () {
                            showClothingForm(item: item);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(17),
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    margin: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFECECE5),
                                      borderRadius:
                                          BorderRadius.circular(13),
                                    ),
                                    child: Stack(
                                      children: [
                                        Center(
                                          child: Icon(
                                            Icons.checkroom,
                                            size: 65,
                                            color: green,
                                          ),
                                        ),
                                        Positioned(
                                          top: 5,
                                          right: 5,
                                          child: IconButton(
                                            onPressed: () {
                                              setState(() {
                                                item.favorite =
                                                    !item.favorite;
                                              });
                                            },
                                            icon: Icon(
                                              item.favorite
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: item.favorite
                                                  ? Colors.red
                                                  : green,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 5,
                                          right: 5,
                                          child: IconButton(
                                            onPressed: () {
                                              deleteClothing(item);
                                            },
                                            icon: const Icon(
                                              Icons.delete_outline,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                      11, 3, 11, 12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        maxLines: 1,
                                        overflow:
                                            TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${item.category} • ${item.color}',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      // Bottom navigation
      bottomNavigationBar: widget.showBottomNav
          ? NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: (index) {
                setState(() {
                  selectedIndex = index;
                });
                _navigateToTab(index);
              },
              indicatorColor: const Color(0xFFDCE8DE),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.camera_alt_outlined),
                  label: 'Scan',
                ),
                NavigationDestination(
                  icon: Icon(Icons.checkroom_outlined),
                  label: 'Closet',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  label: 'Profile',
                ),
              ],
            )
          : null,
    );
  }
}
