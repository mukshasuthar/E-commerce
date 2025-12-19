import 'package:flutter/material.dart';

class SortBottomSheet {
  static show(BuildContext context, Function(String) onSelect) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey, width: 6)),
                ),
                child: const Center(
                  child: Text(
                    "Sort by",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, fontFamily: 'metropolis'),
                  ),
                ),
              ),

              ListTile(
                title: const Text("Popular"),
                onTap: () => onSelect("popular"),
              ),
              ListTile(
                title: const Text("Newest"),
                onTap: () => onSelect("newest"),
              ),
              ListTile(
                title: const Text("Customer review"),
                onTap: () => onSelect("review"),
              ),
              ListTile(title: const Text("Price: lowest to high"),
              onTap: () => onSelect("price: lowest to high"),
              ),
              ListTile(title: const Text("Price: highest to low"),
              onTap: () => onSelect("price: highest to low"),
              ),
            ],
          ),
        );
      },

    );
  }
}
