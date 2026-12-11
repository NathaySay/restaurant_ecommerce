import 'package:balancika_demo/Featured/ECommerce/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class DishImage extends StatelessWidget {
  const DishImage({super.key, required this.image, this.fit = BoxFit.cover});

  final String image;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final String source = image.trim();
    if (source.isEmpty) return _placeholder();

    final Uri? uri = Uri.tryParse(source);
    final bool isNetworkImage =
        uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
    final Widget imageWidget = isNetworkImage
        ? Image.network(source, fit: fit, errorBuilder: _onImageError)
        : Image.asset(source, fit: fit, errorBuilder: _onImageError);

    return imageWidget;
  }

  Widget _onImageError(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) => _placeholder();

  Widget _placeholder() => Container(
    color: AppColors.sand,
    alignment: Alignment.center,
    child: const Icon(Icons.restaurant, color: AppColors.taupe, size: 28),
  );
}
