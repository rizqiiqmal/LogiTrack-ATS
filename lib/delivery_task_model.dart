class DeliveryTask {
  final int id;
  final String resi;
  final String penerima;
  final bool isDelivered;

  // Constructor
  const DeliveryTask({
    required this.id,
    required this.resi,
    required this.penerima,
    required this.isDelivered,
  });

  // Factory constructor untuk membuat instance dari JSON map
  factory DeliveryTask.fromJson(Map<String, dynamic> json) {
    return DeliveryTask(
      id: json['id'],
      resi: json['resi'],
      penerima: json['penerima'],
      isDelivered: json['is_delivered'],
    );
  }
}