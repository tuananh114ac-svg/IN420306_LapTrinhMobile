import 'package:flutter/foundation.dart';

class ContainerDimensionController extends ChangeNotifier {
  double _radius = 50.0;
  String? _errorMessage;

  double get radius => _radius;
  String? get errorMessage => _errorMessage;

  bool updateRadius(String rawInput) {
    final parsed = double.tryParse(rawInput.trim());
    if (parsed == null) {
      _errorMessage = 'Vui lòng nhập số từ 10 đến 200';
      notifyListeners();
      return false;
    }
    if (parsed < 10 || parsed > 200) {
      _errorMessage = 'Bán kính phải nằm trong khoảng 10 đến 200 pixel';
      notifyListeners();
      return false;
    }
    _radius = parsed;
    _errorMessage = null;
    notifyListeners();
    return true;
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }
}