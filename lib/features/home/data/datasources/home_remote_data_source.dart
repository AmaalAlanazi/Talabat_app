import 'dart:developer';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:talabat_app/core/common/models/grocery_list_model/grocery_list_model.dart';
import 'package:talabat_app/core/errors/network_exceptions.dart';

abstract class BaseHomeRemoteDataSource {
  Future<List<GroceryListModel>> getGroceryLists();
}

@LazySingleton(as: BaseHomeRemoteDataSource)
class HomeRemoteDataSource implements BaseHomeRemoteDataSource {
  final SupabaseClient _supabase;

  HomeRemoteDataSource(this._supabase);

  @override
  Future<List<GroceryListModel>> getGroceryLists() async {
    try {
      final response = await _supabase
          .from('list')
          .select('''
          id,
          name,
          description,
          url,
          created_at,
          created_by,
          claimed_by,
          is_claimed
        ''')
          .order('created_at', ascending: false);

      return response.map<GroceryListModel>((item) {
        return GroceryListModel.fromJson({
          'id': item['id'],
          'title': item['name'],
          'description': item['description'],
          'coverImageUrl': item['url'],
          'createdAt': item['created_at'],
          'claimedBy': item['claimed_by'],
          'isClaimed': item['is_claimed'],
        });
      }).toList();
    } catch (error) {
      log('❌ Error fetching from list: $error');
      throw FailureExceptions.getException(error);
    }
  }
}
