import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/player_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_font_sizes.dart';
import '../../utils/app_font_weights.dart';
import '../common_button.dart';
import '../common_text.dart';
import 'ad_badge.dart';
import 'gradient_border_card.dart';

// class PlayerCard extends StatelessWidget {
//   final PlayerModel player;
//   final VoidCallback? onTap;
//
//   const PlayerCard({
//     super.key,
//     required this.player,
//     this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GradientBorderCard(
//       onTap: onTap,
//       padding: EdgeInsets.zero,
//       borderRadius: 14,
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(12.5.r),
//         child: AspectRatio(
//           aspectRatio: 0.75,
//           child: Stack(
//             fit: StackFit.expand,
//             children: [
//               Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: player.imageGradient,
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//                 child: Icon(
//                   Icons.person,
//                   size: 64.sp,
//                   color: Colors.white.withValues(alpha: 0.25),
//                 ),
//               ),
//               Positioned(
//                 top: 48.h,
//                 left: 8.w,
//                 child: Text(player.flag, style: TextStyle(fontSize: 30.sp)),
//               ),
//               Positioned(
//                 left: 0,
//                 right: 0,
//                 bottom: 0,
//                 child: Container(
//                   padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 6.w),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withValues(alpha: 0.85),
//                       ],
//                     ),
//                   ),
//                   child: CommonText(
//                     text: player.name,
//                     fontSize: AppFontSizes.fontSmall,
//                     fontWeight: AppFontWeights.semiBold,
//                     color: Colors.white,
//                     textAlign: TextAlign.center,
//                     softWrap: true,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class PlayerCard extends StatelessWidget {
  final PlayerModel player;
  final VoidCallback? onTap;

  const PlayerCard({super.key, required this.player, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GradientBorderCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      borderRadius: 14,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.5.r),
        child: AspectRatio(
          aspectRatio: 0.75,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                player.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                loadingBuilder:
                    (
                      BuildContext context,
                      Widget child,
                      ImageChunkEvent? loadingProgress,
                    ) {
                      if (loadingProgress == null) {
                        return child;
                      }

                      return Center(
                        child: SizedBox(
                          width: 28.w,
                          height: 28.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.black12,
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.white54,
                      size: 40.sp,
                    ),
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.85),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 40.h,
                left: 10.w,
                child: Text(player.flag, style: TextStyle(fontSize: 30.sp)),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 12.h,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: CommonText(
                    text: player.name,
                    fontSize: AppFontSizes.fontSmall,
                    fontWeight: AppFontWeights.semiBold,
                    color: Colors.white,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
