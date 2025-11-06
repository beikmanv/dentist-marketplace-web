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
}

enum RequestType { materials, labwork }

/// ---------- Core Users ----------
class AppUser {
  final String id;
  final String name;
  final String email;        // non-null email used throughout the app
  final Role role;
  final LatLng location;     // guaranteed non-null (fallback in fromMap)
  final double? rating;      // nullable to avoid double? -> double issues
  final String? about;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.location,
    this.rating,
    this.about,
  });

  /// Build from Firestore map
  factory AppUser.fromMap(String id, Map<String, dynamic> m) {
    final roleStr = (m['role'] as String?)?.toLowerCase() ?? 'dentist';
    final role = Role.values.firstWhere(
      (r) => r.name == roleStr,
      orElse: () => Role.dentist,
    );

    // Defensive parsing of lat/lng that might be null/missing
    final double? lat = (m['lat'] as num?)?.toDouble();
    final double? lng = (m['lng'] as num?)?.toDouble();

    return AppUser(
      id: id,
      name: (m['name'] as String?) ?? 'User',
      email: (m['email'] as String?) ?? '',
      role: role,
      location: (lat != null && lng != null)
          ? LatLng(lat, lng)
          : const LatLng(41.0082, 28.9784), // fallback: Istanbul
      rating: (m['rating'] is num) ? (m['rating'] as num).toDouble() : null,
      about: m['about'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'role': role.name,
        'lat': location.latitude,
        'lng': location.longitude,
        if (rating != null) 'rating': rating,
        if (about != null) 'about': about,
      };

  AppUser copyWith({
    String? name,
    String? email,
    Role? role,
    LatLng? location,
    double? rating,
    String? about,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      location: location ?? this.location,
      rating: rating ?? this.rating,
      about: about ?? this.about,
    );
  }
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
  final String? acceptedLabId;
  final String? acceptedSupplierId; // supplier OR laboratory
  final RequestStatus status;
  final List<MaterialItem> items;
  final double maxDistanceKm;
  final DateTime createdAt;
  final String? targetId; // for labwork (chosen laboratory)
  final LatLng? destination; // optional: used for map/location
  final String? note; // optional: dentist's note / case notes
  final DateTime? requiredBy;
  final String? idemKey;

  const RequestItem({
    required this.id,
    required this.type,
    required this.dentistId,
    this.acceptedLabId,
    this.acceptedSupplierId,
    required this.status,
    required this.items,
    required this.maxDistanceKm,
    required this.createdAt,
    this.targetId,
    this.destination,
    this.note,
    this.requiredBy,
    this.idemKey,
  });

  RequestItem copyWith({
    String? acceptedLabId,
    String? acceptedSupplierId,
    RequestStatus? status,
    String? note,
  }) {
    return RequestItem(
      id: id,
      type: type,
      dentistId: dentistId,
      acceptedLabId: acceptedLabId ?? this.acceptedLabId,
      acceptedSupplierId: acceptedSupplierId ?? this.acceptedSupplierId,
      status: status ?? this.status,
      items: items,
      maxDistanceKm: maxDistanceKm,
      createdAt: createdAt,
      targetId: targetId,
      destination: destination,
      note: note ?? this.note,
      requiredBy: requiredBy,
      idemKey: idemKey,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'dentistId': dentistId,
        'acceptedLabId': acceptedLabId,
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
        'requiredBy': requiredBy?.toIso8601String(),
        'idemKey': idemKey,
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