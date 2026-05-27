import 'package:get/get.dart';

import '../controller/win_scratch/win_scratch_controller.dart';

class WinScratchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WinScratchController>(() => WinScratchController());
  }
}

