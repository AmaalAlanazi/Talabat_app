

import 'package:flutter/material.dart';
import 'package:talabat_app/features/add_item_list/presentation/widgets/add_item_list_view.dart';
class AddItemListFeatureScreen extends StatelessWidget {
  const AddItemListFeatureScreen({super.key, required this.isEdit});
  final bool isEdit;

  @override
  Widget build(BuildContext context) {
    return const AddItemListView(); 
  }
}

