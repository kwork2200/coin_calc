import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../routes/app_routes.dart';
import '../../services/remote_config_service.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  var currentPage = 0.obs;

  // ── Page 1 : Player Style ────────────────────────────────────────────────
  var selectedStyle = ''.obs;

  final List<String> playerStyles = [
    'Attacking Players',
    'Defending Players',
    'Athleticism Players',
    'Central Midfielder',
    'Attacking Midfielder',
    'Left Midfielder',
    'Right Midfielder',
    'Left Back Player',
    'Right Back Player',
    'Center Back',
    'Goalkeeper',
  ];

  void selectStyle(String style) => selectedStyle.value = style;

  // ── Page 2 : Player Interest ─────────────────────────────────────────────
  var selectedPlayers = <String>{}.obs;

  final List<Map<String, String>> players = [
    {
      'name': 'F. De Jong',
      'image':
      'https://thumbs.dreamstime.com/b/frenkie-de-jong-plays-la-liga-match-fc-barcelona-real-betis-camp-nou-stadium-barcelona-aug-frenkie-de-200981749.jpg',
    },
    {
      'name': 'T. Kroos',
      'image':
      'https://e2.365dm.com/14/01/800x600/toni-kroos-bayern-munich_3073696.jpg?20140719172546',
    },
    {
      'name': 'M. Salah',
      'image':
      'https://platform.vox.com/wp-content/uploads/sites/2/chorus/uploads/chorus_asset/file/11494969/GettyImages_944396220.jpg?quality=90&strip=all&crop=0%2C4.2124542124542%2C100%2C91.575091575092&w=2400',
    },
    {
      'name': 'A. Griezmann',
      'image':
      'https://static01.nyt.com/images/2022/12/14/multimedia/14world-cup-france-morocco-griezmann-topart-1-588e/14world-cup-france-morocco-griezmann-topart-1-588e-mediumSquareAt3X.jpg',
    },
    {
      'name': 'P. Pedri',
      'image':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnFttydrAsPqy86JKzj3rEpxiQLTJJzPB-jg&s',
    },
    {
      'name': 'K. De Bruyne',
      'image':
      'https://i.guim.co.uk/img/media/e700f506d2741eef1ea5a97503af352a3c1415bd/0_0_3180_1908/master/3180.jpg?width=1200&height=1200&quality=85&auto=format&fit=crop&s=a5c6226b3ec7d63cd851661ad5c5328d',
    },
    {
      'name': 'V. van Dijk',
      'image':
      'https://i.pinimg.com/736x/5e/5f/87/5e5f8792a1cc347807314d5885709e0a.jpg',
    },
    {
      'name': 'L. Messi',
      'image':
      'https://media.gettyimages.com/id/98648154/photo/barcelona-spain-lionel-messi-of-barcelona-takes-a-free-kick-during-the-la-liga-match-between.jpg?s=612x612&w=gi&k=20&c=q0z12KG8PWVv3XXuXrs4ZFdsSG4HmRgkuxtLnpZ8jno=',
    },
  ];

  void togglePlayer(String name) {
    if (selectedPlayers.contains(name)) {
      selectedPlayers.remove(name);
    } else {
      selectedPlayers.add(name);
    }
  }

  bool isPlayerSelected(String name) => selectedPlayers.contains(name);

  // ── Page 3 : Country ─────────────────────────────────────────────────────
  var selectedCountry = ''.obs;

  /// Each entry: name, flagEmoji, flagColors (for the mini flag widget)
  final List<Map<String, dynamic>> countries = [
    {
      'name': 'Belgium',
      'emoji': '🇧🇪',
      'colors': [Color(0xFF1A1A1A), Color(0xFFFFD700), Color(0xFFED2939)],
    },
    {
      'name': 'Portugal',
      'emoji': '🇵🇹',
      'colors': [Color(0xFF006600), Color(0xFFFF0000)],
    },
    {
      'name': 'Brazil',
      'emoji': '🇧🇷',
      'colors': [Color(0xFF009B3A), Color(0xFFFFDF00)],
    },
    {
      'name': 'Netherlands',
      'emoji': '🇳🇱',
      'colors': [Color(0xFFAE1C28), Color(0xFFFFFFFF), Color(0xFF21468B)],
    },
    {
      'name': 'Spain',
      'emoji': '🇪🇸',
      'colors': [Color(0xFFAA151B), Color(0xFFF1BF00), Color(0xFFAA151B)],
    },
    {
      'name': 'Argentina',
      'emoji': '🇦🇷',
      'colors': [Color(0xFF74ACDF), Color(0xFFFFFFFF), Color(0xFF74ACDF)],
    },
    {
      'name': 'France',
      'emoji': '🇫🇷',
      'colors': [Color(0xFF002395), Color(0xFFFFFFFF), Color(0xFFED2939)],
    },
    {
      'name': 'Germany',
      'emoji': '🇩🇪',
      'colors': [Color(0xFF1A1A1A), Color(0xFFDD0000), Color(0xFFFFCE00)],
    },
  ];

  void selectCountry(String country) => selectedCountry.value = country;

  // ── Navigation ────────────────────────────────────────────────────────────
  void next() {
    openRemoteUrl();
    if (currentPage.value < 2) {
      currentPage.value++;
      pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      openRemoteUrl();
      Get.offNamed(AppRoutes.home);
    }
  }

  bool get canProceed {
    switch (currentPage.value) {
      case 0:
        return selectedStyle.isNotEmpty;
      case 1:
        return selectedPlayers.isNotEmpty;
      case 2:
        return selectedCountry.isNotEmpty;
      default:
        return false;
    }
  }
  Future<void> openRemoteUrl() async {
    final url = RemoteConfigService.instance.appUrl;

    // final uri = Uri.parse(url);
    //
    // if (await canLaunchUrl(uri)) {
    //   await launchUrl(uri, mode: LaunchMode.externalApplication);
    // }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}