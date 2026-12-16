// Searchable bottom-sheet picker, shared by onboarding (location step) and
// the profile's Location edit pop-up.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../colors/app_color.dart';
import '../colors/wedlock_palette.dart';

void showSearchSelectionSheet({
  required BuildContext context,
  required String title,
  required List<String> items,
  required String selectedValue,
  required Function(String) onSelected,
  bool allowCustomInput = false,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return SearchSelectionBottomSheet(
        title: title,
        items: items,
        selectedValue: selectedValue,
        allowCustomInput: allowCustomInput,
        onSelected: onSelected,
      );
    },
  );
}

class SearchSelectionBottomSheet extends StatefulWidget {
  final String title;
  final List<String> items;
  final String selectedValue;
  final bool allowCustomInput;
  final Function(String) onSelected;

  const SearchSelectionBottomSheet({
    super.key,
    required this.title,
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.allowCustomInput = false,
  });

  @override
  State<SearchSelectionBottomSheet> createState() =>
      SearchSelectionBottomSheetState();
}

class SearchSelectionBottomSheetState
    extends State<SearchSelectionBottomSheet> {
  late List<String> filteredItems;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredItems = List<String>.from(widget.items);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _filter(String query) {
    final q = query.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        filteredItems = List<String>.from(widget.items);
      } else {
        filteredItems = widget.items
            .where((item) => item.toLowerCase().contains(q))
            .toList();
      }
    });
  }

  void _promptCustomInput() {
    Navigator.pop(context);
    final customController = TextEditingController();
    Get.defaultDialog(
      title: "Enter State / Province",
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: TextField(
          controller: customController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "e.g. Queensland, Ontario...",
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      textConfirm: "Save",
      confirmTextColor: Colors.white,
      buttonColor: AppColor.secondaryColor,
      onConfirm: () {
        final text = customController.text.trim();
        if (text.isNotEmpty) {
          widget.onSelected(text);
        }
        Get.back();
      },
      textCancel: "Cancel",
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.75,
      ),
      margin: EdgeInsets.only(bottom: bottomInset),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            margin: const EdgeInsets.only(top: 10, bottom: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: WedlockPalette.slate800,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // Search Field
          if (widget.items.length > 5)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: WedlockPalette.slate100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: _filter,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
                    hintText: "Search...",
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 1, color: WedlockPalette.slate100),

          // Items list
          Expanded(
            child: filteredItems.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "No matches found",
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          if (widget.allowCustomInput) ...[
                            const SizedBox(height: 12),
                            TextButton.icon(
                              onPressed: _promptCustomInput,
                              icon: const Icon(Icons.add),
                              label: const Text("Enter custom state"),
                            ),
                          ],
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 6),
                    itemCount: filteredItems.length,
                    separatorBuilder: (context, index) => const Divider(
                      height: 1,
                      thickness: 0.5,
                      color: WedlockPalette.slate100,
                    ),
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      final isSelected = item == widget.selectedValue;

                      return ListTile(
                        dense: true,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        title: Text(
                          item,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: isSelected
                                ? AppColor.secondaryColor
                                : WedlockPalette.slate800,
                          ),
                        ),
                        trailing: isSelected
                            ? const Icon(
                                Icons.check_circle,
                                color: AppColor.secondaryColor,
                                size: 20,
                              )
                            : (item == "Other" && widget.allowCustomInput)
                                ? const Icon(
                                    Icons.edit_outlined,
                                    color: Colors.grey,
                                    size: 18,
                                  )
                                : null,
                        onTap: () {
                          if (item == "Other" && widget.allowCustomInput) {
                            _promptCustomInput();
                          } else {
                            widget.onSelected(item);
                            Navigator.pop(context);
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
