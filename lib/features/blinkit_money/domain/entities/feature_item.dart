enum FeatureIconType { tap, wifi, refund }

class FeatureItem {
  final String title;
  final String subtitle;
  final FeatureIconType iconType;

  const FeatureItem({
    required this.title,
    required this.subtitle,
    required this.iconType,
  });
}
