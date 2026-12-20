import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../models/spot.dart';
import '../models/stamp_record.dart';
import '../repositories/interfaces/spot_repository.dart';
import '../repositories/interfaces/stamp_repository.dart';
import '../services/location_service.dart';

class SpotDetailViewModel extends ChangeNotifier {
  SpotDetailViewModel({
    required this.spotRepository,
    required this.stampRepository,
    required this.locationService,
  });

  final SpotRepository spotRepository;

  final StampRepository stampRepository;

  final LocationService locationService;

  Spot? _spot;

  bool _isLoading = false;

  bool _isCheckedIn = false;

  String? _photoPath;

  double? _distanceMeters;

  String? _checkInMessage;

  final ImagePicker _picker = ImagePicker();

  bool _isSavingPhoto = false;

  String? _photoError;
  double? _checkedInLatitude;

  double? _checkedInLongitude;

  DateTime? _checkedInAt;

  String? _stampImagePath;

  String? _errorMessage;

  String? get stampImagePath => _stampImagePath;

  String? get errorMessage => _errorMessage;

  bool get isSavingPhoto => _isSavingPhoto;

  String? get photoError => _photoError;

  List<StampRecord> _visitHistory = [];

  Spot? get spot => _spot;

  bool get isLoading => _isLoading;

  bool get isCheckedIn => _isCheckedIn;

  String? get photoPath => _photoPath;

  List<StampRecord> get visitHistory => _visitHistory;

  bool get hasPhoto => _photoPath != null;

  bool get canCreateStamp =>
      _isCheckedIn &&
      _photoPath != null &&
      _photoPath!.isNotEmpty &&
      _visitHistory.isEmpty &&
      !_isLoading &&
      !_isSavingPhoto;

  double? get distanceMeters => _distanceMeters;

  String? get checkInMessage => _checkInMessage;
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
    if (_spot == null) {
      return;
    }

    try {
      final current = await locationService.getCurrentPosition();
      debugPrint(
        '現在地: '
        '${current.latitude}, '
        '${current.longitude}',
      );
      final distance = locationService.calculateDistanceMeters(
        startLat: current.latitude,
        startLng: current.longitude,
        endLat: _spot!.latitude,
        endLng: _spot!.longitude,
      );

      _distanceMeters = distance;

      if (distance <= 2000 && current.accuracy <= 50) {
        _isCheckedIn = true;

        _checkedInLatitude = current.latitude;

        _checkedInLongitude = current.longitude;

        _checkedInAt = DateTime.now();

        _checkInMessage = 'チェックイン成功';
      } else if (current.accuracy > 50) {
        _checkInMessage =
            'GPSの精度が不足しています。'
            '屋外でもう一度お試しください';
      } else {
        _checkInMessage =
            'スポットまで'
            '${distance.toStringAsFixed(0)}m離れています';
      }

      notifyListeners();
    } catch (e) {
      _checkInMessage = '位置情報を取得できません';

      notifyListeners();
    }
  }

  Future<String> _savePhotoToAppFolder(XFile image) async {
    final appDir = await getApplicationDocumentsDirectory();

    final imageDir = Directory(p.join(appDir.path, 'photos'));

    if (!await imageDir.exists()) {
      await imageDir.create(recursive: true);
    }

    final extension = p.extension(image.path);

    final fileName =
        'spot_${_spot!.id}_'
        '${DateTime.now().microsecondsSinceEpoch}'
        '$extension';

    final savedPath = p.join(imageDir.path, fileName);

    final savedFile = await File(image.path).copy(savedPath);

    return savedFile.path;
  }

  Future<bool> takePhoto() async {
    if (_spot == null || _isSavingPhoto) {
      return false;
    }

    _isSavingPhoto = true;
    _photoError = null;

    notifyListeners();

    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1600,
      );

      if (image == null) {
        return false;
      }

      final savedPath = await _savePhotoToAppFolder(image);

      _photoPath = savedPath;

      return true;
    } catch (e) {
      _photoError = '写真の保存に失敗しました: $e';

      debugPrint(_photoError);

      return false;
    } finally {
      _isSavingPhoto = false;

      notifyListeners();
    }
  }

  Future<bool> pickPhoto() async {
    if (_spot == null || _isSavingPhoto) {
      return false;
    }

    _isSavingPhoto = true;
    _photoError = null;

    notifyListeners();

    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1600,
      );

      if (image == null) {
        return false;
      }

      final savedPath = await _savePhotoToAppFolder(image);

      _photoPath = savedPath;

      return true;
    } catch (e) {
      _photoError = '写真の保存に失敗しました: $e';

      return false;
    } finally {
      _isSavingPhoto = false;

      notifyListeners();
    }
  }

  //写真を登録
  Future<void> setPhoto(String path) async {
    _photoPath = path;

    notifyListeners();
  }

  //スタンプを作成
  Future<bool> createStamp(String generatedImagePath) async {
    if (!canCreateStamp ||
        _spot == null ||
        _checkedInLatitude == null ||
        _checkedInLongitude == null ||
        _checkedInAt == null) {
      _errorMessage = 'チェックインと写真撮影を完了してください';

      notifyListeners();

      return false;
    }

    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final stamp = StampRecord(
        id: 0,
        spotId: _spot!.id,
        spotName: _spot!.name,
        imagePath: _photoPath!,
        stampImagePath: generatedImagePath,
        acquiredAt: _checkedInAt!,
        latitude: _checkedInLatitude!,
        longitude: _checkedInLongitude!,
      );

      await stampRepository.saveStamp(stamp);

      _stampImagePath = generatedImagePath;

      _visitHistory = await stampRepository.getAllStamps().then(
        (items) => items.where((e) => e.spotId == _spot!.id).toList(),
      );

      return true;
    } catch (e) {
      _errorMessage = 'スタンプ登録に失敗しました: $e';

      return false;
    } finally {
      _isLoading = false;

      notifyListeners();
    }
  }
}
