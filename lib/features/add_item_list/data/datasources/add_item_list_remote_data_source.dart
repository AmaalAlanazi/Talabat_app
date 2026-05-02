
import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:talabat_app/features/add_item_list/data/model/add_items_model.dart';
import 'package:talabat_app/features/add_item_list/domain/entities/item_insert.dart';
import 'package:uuid/uuid.dart';

abstract class BaseAddItemsRemoteDataSource {
  Future<AddItemsModel> insert({
    required String? name,
    required String? description,
    required String? imagePath,
    required List<ItemInsert> items,
  });
}

@LazySingleton(as: BaseAddItemsRemoteDataSource)
class AddItemsRemoteDataSource implements BaseAddItemsRemoteDataSource {
  final SupabaseClient _supabase;

  AddItemsRemoteDataSource(this._supabase);

  final _uuid = const Uuid();

@override
Future<AddItemsModel> insert({
  required String? name,
  required String? description,
  required String? imagePath,
  required List<ItemInsert> items,
}) async {
  try {
    final list = await _createList(name, description);
    final listId = list["id"];

    /// upload cover image
    if (imagePath != null) {
      final imageUrl = await _uploadImage(
        path: imagePath,
        folder: "lists",
      );

      await _updateListImage(listId, imageUrl);
      list["cover_image_url"] = imageUrl;
    }

    /// insert items
    await Future.wait(
      items.map((item) => _insertItem(item, listId)),
    );

    return AddItemsModel.fromJson(list);
  } catch (e) {
    print("ERROR INSERT: $e");
    throw Exception("Insert failed: $e");
  }
}

  Future<Map<String, dynamic>> _createList(
    String? name,
    String? description,
  ) async {
    return await _supabase
        .from("list")
        .insert({"name": name, "description": description})
        .select()
        .single();
  }

  Future<String> _uploadImage({
    required String path,
    required String folder,
  }) async {
    final fileName = '$folder/${_uuid.v4()}.png';

    await _supabase.storage
        .from('images')
        .upload(
          fileName,
          File(path),
          fileOptions: const FileOptions(upsert: true),
        );

    return _supabase.storage.from('images').getPublicUrl(fileName);
  }

  Future<void> _updateListImage(String listId, String url) async {
    await _supabase.from("list").update({"url": url}).eq("id", listId);
  }

  Future<void> _insertItem(ItemInsert item, String listId) async {
    String? imageUrl;

    if (item.imagePath != null) {
      imageUrl = await _uploadImage(path: item.imagePath!, folder: "grocery_items");
    }
await _supabase.from("grocery_items").insert({
  "name": item.name ?? "",
  "quantity": item.quantity,
  "notes": item.notes,
  "image_url": imageUrl,
  "list_id": listId,
  "status": "pending",
});
  }
}

