import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/widgets.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DorCachedImage extends StatelessWidget {
  const DorCachedImage({
    required String imageUrl,
    this.fit = BoxFit.cover,
    double? width,
    double? height,
    super.key,
  }) : _imageUrl = imageUrl,
       _width = width,
       _height = height;

  final String _imageUrl;
  final BoxFit fit;
  final double? _width;
  final double? _height;

  @override
  Widget build(BuildContext context) => CachedNetworkImage(
    imageUrl: _imageUrl,
    imageBuilder: (_, ImageProvider<Object> imageProvider) => Container(
      width: _width ?? double.infinity,
      height: _height,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: imageProvider,
          fit: fit,
        ),
      ),
    ),
    placeholder: (_, __) => SizedBox(
      width: _width ?? double.infinity,
      height: _height,
      child: Center(
        child: DorLoader(
          size: context.spacing.l,
          color: context.colors.primary,
        ),
      ),
    ),
    errorWidget: (_, __, ___) => SizedBox(
      width: _width ?? double.infinity,
      height: _height,
      child: Center(
        child: Image.asset(
          Assets.images.illustrations.logoBrand.path,
          fit: BoxFit.contain,
          height: context.spacing.xxl,
          width: context.spacing.xxl,
        ),
      ),
    ),
  );
}
