import 'package:flutter/foundation.dart';

import '../models/stamp_record.dart';
import '../repositories/interfaces/stamp_repository.dart';

class StampViewModel extends ChangeNotifier {
  StampViewModel({
    required StampRepository repository,
  }) : _repository = repository;

  final StampRepository _repository;

  List<StampRecord> _stamps = [];

  bool _isLoading = false;

  String? _errorMessage;

  int _requestId = 0;

  bool _disposed = false;

  List<StampRecord> get stamps =>
      List.unmodifiable(_stamps);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  int get stampCount => _stamps.length;

  bool get isEmpty => _stamps.isEmpty;

  Future<void> load() async {
    final requestId = ++_requestId;

    _isLoading = true;
    _errorMessage = null;

    _notify();

    try {
      final result = await _repository.getAllStamps();

      if (_disposed || requestId != _requestId) {
        return;
      }

      _stamps = result;
    } catch (e) {
      if (_disposed || requestId != _requestId) {
        return;
      }

      _errorMessage = 'スタンプ取得エラー: $e';
      debugPrint(_errorMessage);
    } finally {
      if (!_disposed && requestId == _requestId) {
        _isLoading = false;
        _notify();
      }
    }
  }

  Future<void> refresh() async {
    await load();
  }

  Future<bool> deleteStamp(int id) async {
    try {
      await _repository.deleteStamp(id);

      await load();

      return _errorMessage == null;
    } catch (e) {
      _errorMessage = '削除エラー: $e';

      _notify();

      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _requestId++;
    super.dispose();
  }
}