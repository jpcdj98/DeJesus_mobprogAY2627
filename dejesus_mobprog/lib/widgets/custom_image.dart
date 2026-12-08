import 'package:material_ui/material_ui.dart';

class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    required this.source,
    required this.width,
    required this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image_not_supported_outlined,
  });

  final String? source;
  final double width;
  final double height;
  final BoxFit fit;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final imageSource = source?.trim();
    if (imageSource == null || imageSource.isEmpty) {
      return SizedBox(width: width, height: height, child: _fallback());
    }

    final uri = Uri.tryParse(imageSource);
    final isNetworkImage =
        uri != null && (uri.scheme == 'http' || uri.scheme == 'https');

    if (isNetworkImage) {
      return Image.network(
        imageSource,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: _errorBuilder,
      );
    }

    return Image.asset(
      imageSource,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: _errorBuilder,
    );
  }

  Widget _errorBuilder(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    debugPrint('Could not load image "$source": $error');
    return _fallback();
  }

  Widget _fallback() {
    return ColoredBox(
      color: Colors.grey.shade200,
      child: Center(child: Icon(fallbackIcon, color: Colors.grey)),
    );
  }
}
