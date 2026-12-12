abstract interface class LocalRepository<T> {
  Future<T?> findById(String id);

  Future<List<T>> getAll();

  Future<void> save(T value);
}
