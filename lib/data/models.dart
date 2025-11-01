import 'package:latlong2/latlong.dart';

/// ---------- Enums ----------
enum Role { dentist, supplier, lab }
enum RequestStatus {
  requested,   // created and awaiting action (bids or lab acceptance)
  accepted,    // accepted (supplier chosen or lab accepted)
  inProgress,  // lab work/design in progress OR supplier fulfilling
  ready,       // ready for pickup/shipping or dentist review
  delivered,   // delivered/received
  completed,   // closed with rating/payment done
  cancelled,   // optionally used by admin/dentist
}enum RequestType { materials, labwork }

/// ---------- Core Users ----------
class AppUser {
  final String id;
  final String name;
  final Role role;
  final LatLng location;
  final double rating;
  final String? about;

  const AppUser({
    required this.id,
    required this.name,
    required this.role,
    required this.location,
    this.rating = 0,
    this.about,
  });
}

/// ---------- Materials ----------
class MaterialItem {
  final String id;
  final String name;

  const MaterialItem(this.id, this.name);

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
  };
}

/// ---------- Lab Services & Portfolio ----------
class LabService {
  final String id;
  final String name;
  final double price;

  const LabService({
    required this.id,
    required this.name,
    required this.price,
  });
}

class PortfolioCase {
  final String id;
  final String title;
  final List<String> photos;

  const PortfolioCase({
    required this.id,
    required this.title,
    required this.photos,
  });
}

/// ---------- Bids (Supplier offers) ----------
class Bid {
  final String id;
  final String requestId;
  final String supplierId;
  final double price;
  final String eta; // example: "24h", "Same day"
  final DateTime createdAt;

  const Bid({
    required this.id,
    required this.requestId,
    required this.supplierId,
    required this.price,
    required this.eta,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'requestId': requestId,
    'supplierId': supplierId,
    'price': price,
    'eta': eta,
    'createdAt': createdAt.toIso8601String(),
  };
}

/// ---------- Chat ----------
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

  Map<String, dynamic> toJson() => {
    'id': id,
    'requestId': requestId,
    'userId': userId,
    'text': text,
    'sentAt': sentAt.toIso8601String(),
  };
}

/// ---------- Requests (Materials & Labwork) ----------
class RequestItem {
  final String id;
  final RequestType type;
  final String dentistId;
  final String? acceptedSupplierId; // supplier OR laboratory
  final RequestStatus status;
  final List<MaterialItem> items;
  final double maxDistanceKm;
  final DateTime createdAt;
  final String? targetId; // for labwork (chosen laboratory)
  final LatLng? destination; // optional: used for map/location
  final String? note; // optional: dentist's note / case notes

  const RequestItem({
    required this.id,
    required this.type,
    required this.dentistId,
    this.acceptedSupplierId,
    required this.status,
    required this.items,
    required this.maxDistanceKm,
    required this.createdAt,
    this.targetId,
    this.destination,
    this.note,
  });

  RequestItem copyWith({
    String? acceptedSupplierId,
    RequestStatus? status,
    String? note, // <—
  }) {
    return RequestItem(
      id: id,
      type: type,
      dentistId: dentistId,
      acceptedSupplierId: acceptedSupplierId ?? this.acceptedSupplierId,
      status: status ?? this.status,
      items: items,
      maxDistanceKm: maxDistanceKm,
      createdAt: createdAt,
      targetId: targetId,
      destination: destination,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.name,
    'dentistId': dentistId,
    'acceptedSupplierId': acceptedSupplierId,
    'status': status.name,
    'items': items.map((e) => e.toJson()).toList(),
    'maxDistanceKm': maxDistanceKm,
    'createdAt': createdAt.toIso8601String(),
    'targetId': targetId,
    'destination': destination == null
        ? null
        : {'lat': destination!.latitude, 'lng': destination!.longitude},
    'note': note,
  };
}

/// ---------- Legacy compatibility ----------
/// Used by older code paths (Materials flow).
typedef MaterialsRequest = RequestItem;

/// ---------- Laboratory Case Progress ----------
enum LabCaseStage {
  pickup,
  inDesign,
  ready,
  delivered,
}