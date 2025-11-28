class HomeItemEntity {
  final String package_id;
  final String service_id;
  final String service_name;
  final String package_name;

  final String package_old_price;

  final String save_percentage;

  final price;

  HomeItemEntity(
      {required this.package_id,
      required this.service_id,
      required this.service_name,
      required this.package_name,
      required this.package_old_price,
      required this.save_percentage,
      required this.price});
}
