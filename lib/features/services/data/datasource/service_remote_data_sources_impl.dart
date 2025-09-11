import 'package:bilcosglow/features/services/data/datasource/service_remote_datasources.dart';
import 'package:bilcosglow/features/services/data/model/spa_service_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class ServiceRemoteDataSourcesImpl implements ServiceRemoteDatasources {
  final SupabaseClient supabase;
  final Uuid _uuid = const Uuid();
  ServiceRemoteDataSourcesImpl(this.supabase);

  @override
  Future<void> addService(SpaServiceModel service) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('user not logged in');
    final toInsert = service.copyWith(
      id: service.id.isNotEmpty ? service.id : _uuid.v4(),
      userId: userId,
      createdAt: service.createdAt ?? DateTime.now(),
    );
    await supabase.from('services').insert(toInsert.toJson());
  }

  @override
  Future<void> deleteService(String id) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('user not lopgged in');

    await supabase.from('services').delete().eq('id', id).eq('user_id', userId);
  }

  @override
  Future<List<SpaServiceModel>> getAllServices() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('user not logged in ');
    final response = await supabase
        .from('services')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    final data = response as List<dynamic>;

    return data
        .map((e) => SpaServiceModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> updateService(SpaServiceModel service) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('user not logged in');
    await supabase
        .from('services')
        .update(service.toJson())
        .eq('id', service.id)
        .eq('user_id', userId);
  }
}
