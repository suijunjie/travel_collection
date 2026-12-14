import 'package:flutter/foundation.dart';

import '../models/spot.dart';
import '../models/stamp_record.dart';
import '../repositories/interfaces/spot_repository.dart';
import '../repositories/interfaces/stamp_repository.dart';

class SpotDetailViewModel extends ChangeNotifier {
  SpotDetailViewModel({
    required this.spotRepository,
    required this.stampRepository,
  });

  final SpotRepository spotRepository;

  final StampRepository stampRepository;

  Spot? _spot;

  bool _isLoading = false;

  bool _isCheckedIn = false;

  String? _photoPath;

  List<StampRecord> _visitHistory = [];

  Spot? get spot => _spot;

  bool get isLoading => _isLoading;

  bool get isCheckedIn => _isCheckedIn;

  String? get photoPath => _photoPath;

  List<StampRecord> get visitHistory => _visitHistory;

  bool get hasPhoto => _photoPath != null;

  bool get canCreateStamp => _isCheckedIn && _photoPath != null;
  //ロード
  Future<void> load(int spotId) async {
    _isLoading = true;

    notifyListeners();

    _spot = await spotRepository.getSpotById(spotId);

    final allStamps = await stampRepository.getAllStamps();

    _visitHistory = allStamps.where((e) => e.spotId == spotId).toList();

    _isCheckedIn = _visitHistory.isNotEmpty;

    _isLoading = false;

    notifyListeners();
  }

  //チェックイン
  Future<void> checkIn() async {
    _isCheckedIn = true;

    notifyListeners();
  }

  //写真を登録
  Future<void> setPhoto(String path) async {
    _photoPath = path;

    notifyListeners();
  }

  //スタンプを作成
  Future<void> createStamp() async {
    if (!canCreateStamp) {
      return;
    }

    notifyListeners();
  }
}
