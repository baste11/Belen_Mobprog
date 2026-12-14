import 'package:material_ui/material_ui.dart';

// Shows a network image if the path starts with "http", an asset image
// otherwise, and a grey fallback if the path is empty or fails to load.
class AppImage extends StatelessWidget {
  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool circular;
  final IconData fallbackIcon;

  const AppImage({
    super.key,
    this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.circular = false,
    this.fallbackIcon = Icons.image,
  });

  double _iconSize() {
    final w = (width != null && width!.isFinite) ? width! : 80.0;
    final h = (height != null && height!.isFinite) ? height! : 80.0;
    return ((w < h ? w : h) * 0.5).clamp(16.0, 64.0).toDouble();
  }

  Widget _fallback() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: Colors.grey[600], size: _iconSize()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = path?.trim() ?? '';
    Widget image;

    if (p.isEmpty) {
      image = _fallback();
    } else if (p.startsWith('http')) {
      image = Image.network(
        p,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : _fallback(),
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    } else {
      image = Image.asset(
        p,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }

    return circular ? ClipOval(child: image) : image;
  }
}