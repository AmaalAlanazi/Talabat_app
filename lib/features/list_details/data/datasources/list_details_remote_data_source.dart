import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:talabat_app/core/common/models/grocery_item_model/grocery_item_model.dart';
import 'package:talabat_app/core/errors/network_exceptions.dart';
import 'package:talabat_app/features/list_details/data/models/user_model.dart';

abstract class BaseListDetailsRemoteDataSource {
  Future<List<GroceryItemModel>> getListItems(String listId);
  Future<List<UserModel>> getAllUsers();
  Future<bool> claimList(String listId);
  Future<bool> updateItemStatus(String itemId, String status);
  Future<bool> updateListInfo(String listId, String title, String subtitle);
  Future<bool> deleteList(String listId);
}

@LazySingleton(as: BaseListDetailsRemoteDataSource)
class ListDetailsRemoteDataSource implements BaseListDetailsRemoteDataSource {
  final SupabaseClient _supabase;

  ListDetailsRemoteDataSource(this._supabase);

  @override
  Future<List<GroceryItemModel>> getListItems(String listId) async {
    try {
      final response = await _supabase
          .from('item_list')
          .select()
          .eq('list_id', listId);

      return response
          .map<GroceryItemModel>((item) => GroceryItemModel.fromJson(item))
          .toList();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<List<UserModel>> getAllUsers() async {
    try {
      final response = await _supabase.from('users').select('id, name');

      return response
          .map<UserModel>((user) => UserModel.fromJson(user))
          .toList();
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<bool> claimList(String listId) async {
    try {
      await _supabase
          .from('list')
          .update({'is_claimed': true})
          .eq('id', listId);

      return true;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<bool> updateItemStatus(String itemId, String status) async {
    try {
      await _supabase
          .from('item_list')
          .update({'status': status})
          .eq('id', itemId);
      return true;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<bool> updateListInfo(
    String listId,
    String title,
    String subtitle,
  ) async {
    try {
      await _supabase
          .from('list')
          .update({'name': title, 'description': subtitle})
          .eq('id', listId);
      return true;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Future<bool> deleteList(String listId) async {
    try {
      await _supabase.from('item_list').delete().eq('list_id', listId);
      await _supabase.from('grocery_items').delete().eq('list_id', listId);

      await _supabase.from('list').delete().eq('id', listId);

      return true;
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}
