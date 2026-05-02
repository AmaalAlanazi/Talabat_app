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
            is_claimed,
            created_by_user:users!created_by ( name ),
            claimed_by_user:users!claimed_by ( name ),
            item_list ( id )
          ''')
          .order('created_at', ascending: false);

      return response.map<GroceryListModel>((item) {
        final claimerData = item['claimed_by_user'] as Map<String, dynamic>?;
        final claimerName = claimerData?['name'];

        final createdByData = item['created_by_user'] as Map<String, dynamic>?;
        final createdByName = createdByData?['name'];

        final groceryItems = item['item_list'] as List<dynamic>?;

        return GroceryListModel.fromJson({
          'id': item['id'],
          'title': item['name'],
          'description': item['description'],
          'coverImageUrl': item['url'],
          'createdAt': item['created_at'],
          'isClaimed': item['is_claimed'],
          'claimedUserName': claimerName,
          'createdBy': createdByName,
          'itemsCount': groceryItems?.length ?? 0,
        });
      }).toList();
    } catch (error) {
      log('❌ Error fetching from list: $error');
      throw FailureExceptions.getException(error);
    }
  }
}
