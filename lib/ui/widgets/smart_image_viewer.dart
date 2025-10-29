import 'package:my_travaly_screening_task/my_travaly.dart';
import 'dart:developer' as smart_logger;

enum LoadingAnimationType { shimmer, pulse, skeleton, wave }

class SmartImage extends StatelessWidget {
  final String path;
  final double? height;
  final double? width;
  final double? size;
  final BoxFit? fit;
  final BorderRadiusGeometry? imageBorderRadius;
  final Color? color;
  final Color? backgroundColor;
  final GestureTapCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? inkwellBorderRadius;
  final BoxBorder? border;
  final bool isMemCacheEnabled;
  final bool matchTextDirection;
  final BoxShape shape;
  final Clip clipBehavior;
  final Decoration? decoration;
  final AlignmentGeometry? alignment;
  final LoadingAnimationType animationType;
  final bool showLoadingAnimation;

  const SmartImage({
    super.key,
    required this.path,
    this.height,
    this.width,
    this.size,
    this.fit = BoxFit.cover,
    this.imageBorderRadius,
    this.color,
    this.backgroundColor,
    this.onTap,
    this.padding,
    this.margin,
    this.inkwellBorderRadius,
    this.border,
    this.isMemCacheEnabled = true,
    this.matchTextDirection = false,
    this.shape = BoxShape.rectangle,
    this.clipBehavior = Clip.none,
    this.decoration,
    this.alignment,
    this.animationType = LoadingAnimationType.shimmer,
    this.showLoadingAnimation = true,
  });

  @override
  Widget build(BuildContext context) {
    final double? finalHeight = size ?? height;
    final double? finalWidth = size ?? width;
    Widget? child;

    final defaultDecoration = BoxDecoration(borderRadius: imageBorderRadius, border: border, color: backgroundColor, shape: shape);

    if (path.isNullOrEmpty || !path.contains('/')) {
      child = Container(
        height: finalHeight,
        width: finalWidth,
        padding: padding,
        margin: margin,
        clipBehavior: Clip.hardEdge,
        decoration: decoration ?? defaultDecoration,
        child: Image.asset(
          AppImages.icPlaceholder,
          height: finalHeight,
          width: finalWidth,
          fit: BoxFit.contain,
          matchTextDirection: matchTextDirection,
          color: color,
        ),
      );
    }

    if (child == null) {
      switch (path.imageType) {
        case ImageType.svg:
          child = SvgPicture.asset(
            path,
            width: finalWidth,
            height: finalHeight,
            fit: fit ?? BoxFit.contain,
            colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
            matchTextDirection: true,
          );
          break;

        case ImageType.lottieAsset:
          child = Lottie.asset(path, width: finalWidth, height: finalHeight, fit: fit ?? BoxFit.contain);
          break;

        case ImageType.asset:
          child = Image.asset(
            path,
            height: finalHeight,
            width: finalWidth,
            fit: fit ?? BoxFit.cover,
            matchTextDirection: matchTextDirection,
          );
          break;

        case ImageType.file:
          child = Image.file(
            File(path),
            height: finalHeight,
            width: finalWidth,
            fit: fit ?? BoxFit.cover,
            matchTextDirection: matchTextDirection,
          );
          break;

        case ImageType.network:
          child = path.isSvgUrl
              ? SvgPicture.network(path, width: finalWidth, height: finalHeight)
              : CachedNetworkImage(
                  matchTextDirection: matchTextDirection,
                  height: finalHeight,
                  width: finalWidth,
                  fit: fit,
                  errorListener: kDebugMode
                      ? (error) => smart_logger.log("❌ Error in CachedNetworkImage: $path", error: error, name: "SmartImage")
                      : null,
                  errorWidget: (context, url, error) => Image.asset(
                    AppImages.icPlaceholder,
                    height: finalHeight,
                    width: finalWidth,
                    fit: BoxFit.contain,
                    matchTextDirection: matchTextDirection,
                  ),
                  placeholder: (context, url) => showLoadingAnimation
                      ? _buildAnimatedPlaceholder(context, finalHeight, finalWidth)
                      : _buildSimplePlaceholder(context, finalHeight, finalWidth),
                  imageUrl: path,
                  fadeInDuration: const Duration(milliseconds: 400),
                  fadeOutDuration: const Duration(milliseconds: 200),
                );
          break;
      }
    }

    if (finalHeight != null ||
        finalWidth != null ||
        padding != null ||
        margin != null ||
        decoration != null ||
        alignment != null ||
        border != null ||
        imageBorderRadius != null) {
      child = Container(
        height: finalHeight,
        width: finalWidth,
        padding: padding,
        margin: margin,
        clipBehavior: clipBehavior,
        alignment: alignment,
        decoration: decoration ?? BoxDecoration(borderRadius: imageBorderRadius, border: border),
        child: child,
      );
    }
    return onTap != null ? Bounceable(onTap: onTap, child: child) : child;
  }

  Widget _buildAnimatedPlaceholder(BuildContext context, double? height, double? width) {
    final borderRadius = imageBorderRadius is BorderRadius ? imageBorderRadius as BorderRadius : BorderRadius.circular(12);

    switch (animationType) {
      case LoadingAnimationType.shimmer:
        return _buildShimmerPlaceholder(context, height, width, borderRadius);
      case LoadingAnimationType.pulse:
        return _buildPulsePlaceholder(context, height, width, borderRadius);
      case LoadingAnimationType.skeleton:
        return _buildSkeletonPlaceholder(context, height, width, borderRadius);
      case LoadingAnimationType.wave:
        return _buildWavePlaceholder(context, height, width, borderRadius);
    }
  }

  Widget _buildShimmerPlaceholder(BuildContext context, double? height, double? width, BorderRadiusGeometry borderRadius) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      period: const Duration(milliseconds: 1500),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(color: Colors.white, borderRadius: borderRadius),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(Icons.image_outlined, size: (height ?? width ?? 80) * 0.3, color: Colors.grey[400]),
            Positioned(
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shopping_cart_outlined, size: 12, color: Colors.grey[500]),
                    const SizedBox(width: 4),
                    Text(
                      'Loading...',
                      style: TextStyle(fontSize: 10, color: Colors.grey[500], fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimplePlaceholder(BuildContext context, double? height, double? width) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: imageBorderRadius ?? BorderRadius.circular(12)),
      child: Center(
        child: Icon(Icons.image_outlined, size: (height ?? width ?? 80) * 0.3, color: Colors.grey[400]),
      ),
    );
  }

  Widget _buildPulsePlaceholder(BuildContext context, double? height, double? width, BorderRadiusGeometry borderRadius) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.3, end: 1.0),
      duration: const Duration(milliseconds: 800),
      builder: (context, value, child) {
        return AnimatedOpacity(
          opacity: value,
          duration: const Duration(milliseconds: 800),
          child: Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: Colors.grey[200]?.withValues(alpha: value),
              borderRadius: borderRadius,
            ),
            child: Center(
              child: Icon(
                Icons.shopping_bag_outlined,
                size: (height ?? width ?? 80) * 0.25,
                color: Colors.grey[400]?.withValues(alpha: value),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSkeletonPlaceholder(BuildContext context, double? height, double? width, BorderRadiusGeometry borderRadius) {
    return SmartColumn(
      height: height,
      width: width,
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: borderRadius),
      children: [
        Expanded(
          flex: 3,
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(8)),
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                  height: 8,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 8,
                  width: width != null ? width * 0.6 : 100,
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(4)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWavePlaceholder(BuildContext context, double? height, double? width, BorderRadiusGeometry borderRadius) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1200),
      builder: (context, value, child) {
        return Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [(value - 0.3).clamp(0.0, 1.0), value, (value + 0.3).clamp(0.0, 1.0)],
              colors: [Colors.grey[300]!, Colors.grey[100]!, Colors.grey[300]!],
            ),
          ),
          child: Center(
            child: Icon(Icons.image_search_outlined, size: (height ?? width ?? 80) * 0.3, color: Colors.grey[400]),
          ),
        );
      },
    );
  }
}
