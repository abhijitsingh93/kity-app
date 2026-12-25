enum SyncStatus {
  pending,
  inProgress,
  synced,
  conflict,
  failed,
}

class PaginatedResult<T> {
  const PaginatedResult({
    required this.items,
    required this.nextCursor,
  });

  final List<T> items;
  final String? nextCursor;
}

class SyncMutation<T> {
  const SyncMutation({
    required this.idempotencyKey,
    required this.entityId,
    required this.operation,
    required this.payload,
    required this.localUpdatedAt,
  });

  final String idempotencyKey;
  final String entityId;
  final String operation;
  final T payload;
  final DateTime localUpdatedAt;
}

class SyncRecord<T> {
  const SyncRecord({
    required this.entityId,
    required this.revision,
    required this.updatedAt,
    required this.payload,
  });

  final String entityId;
  final int revision;
  final DateTime updatedAt;
  final T payload;
}

abstract interface class RemoteRepository<T> {
  Future<PaginatedResult<SyncRecord<T>>> pull({
    required String? cursor,
  });

  Future<SyncRecord<T>> push(SyncMutation<T> mutation);
}

abstract interface class SyncOutboxStore {
  Future<void> enqueue(Object mutation);

  Future<List<Object>> pendingMutations({int limit = 100});

  Future<void> markSynced(String idempotencyKey);

  Future<void> markConflict({
    required String idempotencyKey,
    required Object conflict,
  });

  Future<void> markFailed({
    required String idempotencyKey,
    required Object error,
  });
}
