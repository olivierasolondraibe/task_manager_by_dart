abstract class Repository<T> {
  Future<List<T>> getAll();

  Future<void> save(List<T> items);

  Future<void> add(T item);

  Future<void> remove(T item);

  Future<void> update(T oldItem, T newItem);

  Future<void> clear();
}