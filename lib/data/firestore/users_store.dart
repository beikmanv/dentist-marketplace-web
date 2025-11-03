import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart';
import '../models.dart';

class UsersStore {
  final FirebaseFirestore db;
  UsersStore(this.db) { _attach(); }

  final List<AppUser> _users = [];
  StreamSubscription? _sub;

  List<AppUser> get users => List.unmodifiable(_users);

  void _attach() {
    _sub?.cancel();
    _sub = db.collection('users').snapshots().listen((snap) {
      _users
        ..clear()
        ..addAll(snap.docs.map((d) {
          final data = d.data() as Map<String, dynamic>;

          // Safe parsing for role
          final roleStr = (data['role'] as String?)?.toLowerCase() ?? 'dentist';
          final role = _roleFrom(roleStr);

          // Safe parsing for location with fallback (Istanbul)
          final double? lat = (data['lat'] as num?)?.toDouble();
          final double? lng = (data['lng'] as num?)?.toDouble();
          final loc = (lat != null && lng != null)
              ? LatLng(lat, lng)
              : const LatLng(41.0082, 28.9784);

          // Optional rating
          final double? rating =
              (data['rating'] is num) ? (data['rating'] as num).toDouble() : null;

          return AppUser(
            id: d.id,
            name: (data['name'] as String?) ?? 'User',
            email: (data['email'] as String?) ?? '',
            role: role,
            location: loc,
            rating: rating,
            about: data['about'] as String?,
          );
        }));
    });
  }

  Role _roleFrom(String s) {
    switch (s) {
      case 'supplier': return Role.supplier;
      case 'lab':
      case 'laboratory': return Role.lab;
      default: return Role.dentist;
    }
  }

  void dispose() => _sub?.cancel();
}