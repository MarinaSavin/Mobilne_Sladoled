class AddonModel {
  final String id, name;
  final int price;
  final bool isAvailable;

  AddonModel({
    required this.id,
    required this.name,
    required this.price,
    this.isAvailable = true,
  });
}
