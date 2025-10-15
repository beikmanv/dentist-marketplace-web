import 'package:latlong2/latlong.dart';

// ====== MODELS ======
enum Role { dentist, supplier, lab }

enum RequestStatus { requested, accepted, completed }

class User {
  final String id;
  final String name;
  final Role role;
  final LatLng location; // simple mock location
  const User({required this.id, required this.name, required this.role, required this.location});
}

class MaterialItem {
  final String id;
  final String name;
  const MaterialItem(this.id, this.name);
}

class Bid {
  final String id;
  final String requestId;
  final String supplierId; // supplier or lab
  final double price;
  final String eta; // text like "2h"
  final DateTime createdAt;
  const Bid({
    required this.id,
    required this.requestId,
    required this.supplierId,
    required this.price,
    required this.eta,
    required this.createdAt,
  });
}

class ChatMessage {
  final String id;
  final String requestId;
  final String userId;
  final String text;
  final DateTime sentAt;
  const ChatMessage({
    required this.id,
    required this.requestId,
    required this.userId,
    required this.text,
    required this.sentAt,
  });
}

class RequestItem {
  final String id;
  final String dentistId;
  final String? acceptedSupplierId; // null until accepted
  final RequestStatus status;
  final List<MaterialItem> items;
  final double maxDistanceKm; // search radius
  final DateTime createdAt;
  const RequestItem({
    required this.id,
    required this.dentistId,
    this.acceptedSupplierId,
    required this.status,
    required this.items,
    required this.maxDistanceKm,
    required this.createdAt,
  });

  RequestItem copyWith({
    String? acceptedSupplierId,
    RequestStatus? status,
  }) => RequestItem(
    id: id,
    dentistId: dentistId,
    acceptedSupplierId: acceptedSupplierId ?? this.acceptedSupplierId,
    status: status ?? this.status,
    items: items,
    maxDistanceKm: maxDistanceKm,
    createdAt: createdAt,
  );
}