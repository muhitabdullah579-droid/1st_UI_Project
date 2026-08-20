import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../Utils/assets_paths.dart';

class BackgroundImage extends StatelessWidget {
  const BackgroundImage({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: SvgPicture.asset(
            Assetpaths.backgroundsvg,
            width: double.maxFinite,
            height: double.maxFinite,
            fit: BoxFit.cover,
          ),
        ),
        child
      ],
    );
  }
}
