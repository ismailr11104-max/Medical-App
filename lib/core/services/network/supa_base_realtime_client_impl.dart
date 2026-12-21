import 'package:medical_app/core/services/network/supa_base_realtime_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseRealtimeClientImpl implements SupabaseRealtimeClient {
  SupabaseRealtimeClientImpl(this._client);

  final SupabaseClient _client;

  @override
  RealtimeChannel subscribeToTable({
    required String channelName,
    required String table,
    PostgresChangeEvent event = PostgresChangeEvent.all,
    String? filterColumn,
    String? filterValue,
    required PostgresChangeHandler onChange,
  }) {
    final filter = (filterColumn != null && filterValue != null)
        ? PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: filterColumn,
            value: filterValue,
          )
        : null;

    final channel = _client.channel(channelName);

    channel.onPostgresChanges(
      event: event,
      schema: 'public',
      table: table,
      filter: filter,
      callback: onChange,
    );

    return channel;
  }

  @override
  Future<void> unSubscribeFromTable(RealtimeChannel channelName) {
    return _client.removeChannel(channelName);
  }
}
