import 'package:cached_network_image/cached_network_image.dart' as img;
import 'package:flutter/cupertino.dart';

import '../app_constants/image_constants.dart';

class AppCachedNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final BoxFit fit;

  const AppCachedNetworkImage({
    this.imageUrl,
    this.fit = BoxFit.cover,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return img.CachedNetworkImage(
      imageUrl: imageUrl ?? "",
      width: double.maxFinite,
      height: double.maxFinite,
      fit: fit,
      errorWidget: (context, url, error) => Image.asset(
        ImageConstants.placeHolder,
        width: double.maxFinite,
        height: double.maxFinite,
        fit: BoxFit.cover,
      ),
      placeholder: (context, url) =>
          const Center(child: CupertinoActivityIndicator()),
    );
  }
}
