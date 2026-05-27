import 'dart:async';
import 'dart:math';

import 'package:get/get.dart';

import '../../utils/app_texts.dart';

class SpinWheelController extends GetxController {
  final RxInt coins = 0.obs;
  final RxBool isSpinning = false.obs;
  final Rxn<DateTime> nextSpinAt = Rxn<DateTime>();
  final RxInt _ticker = 0.obs;
  final RxDouble rotationAngle = 0.0.obs;
  Timer? _timer;

  final List<String> segments = const [
    '10K',
    'ZERO',
    '2K',
    '50K',
    '150K',
    '5K',
    '20K',
    'JACKPOT',
    '15K',
    '100K',
    '1K',
    '5K',
  ];

  final Random _random = Random();

  @override
  void onInit() {
    super.onInit();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _ticker.value = _ticker.value + 1;
      final t = nextSpinAt.value;
      if (t != null && DateTime.now().isAfter(t)) {
        nextSpinAt.value = null;
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  bool get canSpin {
    _ticker.value;
    final t = nextSpinAt.value;
    if (t == null) return true;
    return DateTime.now().isAfter(t);
  }

  String get actionButtonText {
    _ticker.value;
    final t = nextSpinAt.value;
    if (t == null || DateTime.now().isAfter(t)) return AppTexts.spinNow;
    return '${AppTexts.nextSpinAfter} ${_formatDateTime(t)}';
  }
  Future<void> onSpinNowTap() async {
    if (isSpinning.value || !canSpin) return;

    isSpinning.value = true;

    final index = _random.nextInt(segments.length);

    /// each segment angle
    final double segmentAngle = (2 * pi) / segments.length;

    /// extra spins
    final double spins = (2 * pi) * 6;

    /// stop angle
    final double target =
        spins + ((segments.length - index) * segmentAngle);

    rotationAngle.value += target;

    /// wait for animation
    await Future.delayed(const Duration(seconds: 4));

    final label = segments[index];
    final delta = _coinsForLabel(label);

    coins.value += delta;

    /// lock 24 hours
    nextSpinAt.value = DateTime.now().add(const Duration(hours: 24));

    isSpinning.value = false;
  }

  int _coinsForLabel(String label) {
    switch (label) {
      case 'ZERO':
        return 0;
      case 'JACKPOT':
        return 200;
      default:
        final normalized = label.toUpperCase().replaceAll('K', '');
        final value = int.tryParse(normalized);
        if (value == null) return 0;
        return value;
    }
  }

  String _formatDateTime(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    var hour = dt.hour;
    final amPm = hour >= 12 ? 'PM' : 'AM';
    hour = hour % 12;
    if (hour == 0) hour = 12;
    final minute = dt.minute.toString().padLeft(2, '0');

    return '${dt.day} ${months[dt.month - 1]} ${dt.year}, $hour:$minute $amPm';
  }
}
