import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dental_marketplace_models/models/bid.dart';
import 'package:dental_marketplace_models/models/lab_service.dart';
import 'package:dental_marketplace_models/models/material.dart';
import 'package:dental_marketplace_models/models/message.dart';
import 'package:dental_marketplace_models/models/portfolio_case.dart';
import 'package:dental_marketplace_models/models/rating.dart';
import 'package:dental_marketplace_models/models/request.dart';
import 'package:dental_marketplace_models/models/user.dart';
import 'package:firestore_odm/firestore_odm.dart';

part 'schema.g.dart';

@Schema()
@Collection<Bid>("bids")
@Collection<LabService>("lab_services")
@Collection<LabworkRequest>("labwork_requests")
@Collection<Message>("labwork_requests/*/messages")
@Collection<Material>("materials")
@Collection<MaterialsRequest>("materials_requests")
@Collection<Bid>("materials_requests/*/bids")
@Collection<Message>("materials_requests/*/messages")
@Collection<Message>("messages")
@Collection<PortfolioCase>("portfolio_cases")
@Collection<Rating>("ratings")
@Collection<User>("users")
@Collection<Bid>("users/*/bids")
@Collection<Bid>("users/*/materials_requests/*/bids")
@Collection<LabworkRequest>("users/*/labwork_requests")
@Collection<MaterialsRequest>("users/*/materials_requests")
@Collection<LabworkRequest>("users/*/received_labwork_requests")
@Collection<MaterialsRequest>("users/*/received_materials_requests")
@Collection<Message>("users/*/materials_requests/*/messages")
@Collection<Message>("users/*/labwork_requests/*/messages")
@Collection<LabworkRequest>("users/*/received_labwork_requests/*/messages")
@Collection<MaterialsRequest>("users/*/received_materials_requests/*/messages")
@Collection<Rating>("users/*/sent_ratings")
@Collection<Rating>("users/*/received_ratings")
final appSchema = _$AppSchema;
final firestore = FirebaseFirestore.instance;
final db = FirestoreODM(appSchema, firestore: firestore);
