import 'package:material_ui/material_ui.dart';

class CustomImage extends StatelessWidget {
  const CustomImage({
    super.key,
    this.assetPath,
    this.imageUrl,
    this.fit = BoxFit.cover,
    this.placeholder,
  });

  final String? assetPath;
  final String? imageUrl;
  final BoxFit fit;
  final Widget? placeholder;

  Widget _fallback() {
    return ColoredBox(
      color: const Color(0xFFEEF2FF),
      child: Center(
        child:
            placeholder ??
            const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final asset = assetPath?.trim();
    if (asset != null && asset.isNotEmpty) {
      return Image.asset(
        asset,
        fit: fit,
        errorBuilder: (_, _, _) => _fallback(),
      );
    }

    final url = imageUrl?.trim();
    if (url != null && url.isNotEmpty) {
      return Image.network(
        url,
        fit: fit,
        loadingBuilder: (_, child, progress) {
          return progress == null ? child : _fallback();
        },
        errorBuilder: (_, _, _) => _fallback(),
      );
    }

    return _fallback();
  }
}
