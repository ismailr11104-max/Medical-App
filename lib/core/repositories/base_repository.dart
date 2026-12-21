import 'dart:async';

abstract class BaseRepository<T> {
  final StreamController<T> _controller = StreamController<T>.broadcast();

  Stream<T> watch() {
    return _controller.stream;
  }

  void emit(T data) {
    if (!_controller.isClosed) {
      _controller.add(data);
    }
  }

  Future<void> dispose() async {
    await _controller.close();
  }
}
