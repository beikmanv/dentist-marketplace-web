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
@Collection<LabService>('lab_services')
@Collection<Material>('materials')
@Collection<MaterialsRequest>('materials_requests')
@Collection<Bid>('materials_requests/*/bids')
@Collection<Message>('materials_requests/*/messages')
@Collection<PortfolioCase>('portfolio_cases')
@Collection<User>('users')
@Collection<LabworkRequest>('labwork_requests')
@Collection<Bid>('labwork_requests/*/bids')
@Collection<Message>('labwork_requests/*/messages')
@Collection<Rating>('ratings')
final appSchema = _$AppSchema;
final db = FirestoreODM(appSchema);
