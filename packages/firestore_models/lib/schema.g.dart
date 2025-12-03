// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schema.dart';

// **************************************************************************
// Generator: SchemaGenerator2
// **************************************************************************

/// Identifiers for all Firestore collections in the schema
/// Used to map collection paths to their respective collection classes
/// By combining collection classes (e.g., as tuple types),
/// we can use extension methods with record types to reduce boilerplate
/// Example: (_$UsersCollection, _$PostsCollection)
final class _$Lab_servicesCollection {}

final class _$MaterialsCollection {}

final class _$Materials_requestsCollection {}

final class _$BidsCollection {}

final class _$MessagesCollection {}

final class _$Portfolio_casesCollection {}

final class _$UsersCollection {}

final class _$Labwork_requestsCollection {}

final class _$RatingsCollection {}

/// Generated schema class - dummy class that only serves as type marker
class AppSchema extends FirestoreSchema {
  const AppSchema();
}

/// Generated schema instance
const AppSchema _$AppSchema = AppSchema();

/// Class to add collections to `FirestoreODM<AppSchema>`
extension $AppSchemaODM on FirestoreODM<AppSchema> {
  /// Access lab_services collection
  @pragma('vm:prefer-inline')
  FirestoreCollection<
    AppSchema,
    LabService,
    (_$Lab_servicesCollection,),
    LabServicePatchBuilder<LabService>,
    LabServiceFilterBuilderRoot,
    LabServiceOrderByBuilder,
    LabServiceAggregateBuilderRoot
  >
  get labServices => FirestoreCollection(
    query: firestore.collection('lab_services'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => LabService.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: LabServicePatchBuilder<LabService>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: LabServiceFilterBuilderRoot(),
    orderByBuilderFunc: (context) => LabServiceOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        LabServiceAggregateBuilderRoot(context: context),
  );

  /// Access materials collection
  @pragma('vm:prefer-inline')
  FirestoreCollection<
    AppSchema,
    Material,
    (_$MaterialsCollection,),
    MaterialPatchBuilder<Material>,
    MaterialFilterBuilderRoot,
    MaterialOrderByBuilder,
    MaterialAggregateBuilderRoot
  >
  get materials => FirestoreCollection(
    query: firestore.collection('materials'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Material.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MaterialPatchBuilder<Material>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: MaterialFilterBuilderRoot(),
    orderByBuilderFunc: (context) => MaterialOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        MaterialAggregateBuilderRoot(context: context),
  );

  /// Access materials_requests collection
  @pragma('vm:prefer-inline')
  FirestoreCollection<
    AppSchema,
    MaterialsRequest,
    (_$Materials_requestsCollection,),
    MaterialsRequestPatchBuilder<MaterialsRequest>,
    MaterialsRequestFilterBuilderRoot,
    MaterialsRequestOrderByBuilder,
    MaterialsRequestAggregateBuilderRoot
  >
  get materialsRequests => FirestoreCollection(
    query: firestore.collection('materials_requests'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) =>
        MaterialsRequest.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MaterialsRequestPatchBuilder<MaterialsRequest>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: MaterialsRequestFilterBuilderRoot(),
    orderByBuilderFunc: (context) =>
        MaterialsRequestOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        MaterialsRequestAggregateBuilderRoot(context: context),
  );

  /// Access portfolio_cases collection
  @pragma('vm:prefer-inline')
  FirestoreCollection<
    AppSchema,
    PortfolioCase,
    (_$Portfolio_casesCollection,),
    PortfolioCasePatchBuilder<PortfolioCase>,
    PortfolioCaseFilterBuilderRoot,
    PortfolioCaseOrderByBuilder,
    PortfolioCaseAggregateBuilderRoot
  >
  get portfolioCases => FirestoreCollection(
    query: firestore.collection('portfolio_cases'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) =>
        PortfolioCase.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: PortfolioCasePatchBuilder<PortfolioCase>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: PortfolioCaseFilterBuilderRoot(),
    orderByBuilderFunc: (context) =>
        PortfolioCaseOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        PortfolioCaseAggregateBuilderRoot(context: context),
  );

  /// Access users collection
  @pragma('vm:prefer-inline')
  FirestoreCollection<
    AppSchema,
    User,
    (_$UsersCollection,),
    UserPatchBuilder<User>,
    UserFilterBuilderRoot,
    UserOrderByBuilder,
    UserAggregateBuilderRoot
  >
  get users => FirestoreCollection(
    query: firestore.collection('users'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => User.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: UserPatchBuilder<User>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: UserFilterBuilderRoot(),
    orderByBuilderFunc: (context) => UserOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        UserAggregateBuilderRoot(context: context),
  );

  /// Access labwork_requests collection
  @pragma('vm:prefer-inline')
  FirestoreCollection<
    AppSchema,
    LabworkRequest,
    (_$Labwork_requestsCollection,),
    LabworkRequestPatchBuilder<LabworkRequest>,
    LabworkRequestFilterBuilderRoot,
    LabworkRequestOrderByBuilder,
    LabworkRequestAggregateBuilderRoot
  >
  get labworkRequests => FirestoreCollection(
    query: firestore.collection('labwork_requests'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) =>
        LabworkRequest.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: LabworkRequestPatchBuilder<LabworkRequest>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: LabworkRequestFilterBuilderRoot(),
    orderByBuilderFunc: (context) =>
        LabworkRequestOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        LabworkRequestAggregateBuilderRoot(context: context),
  );

  /// Access ratings collection
  @pragma('vm:prefer-inline')
  FirestoreCollection<
    AppSchema,
    Rating,
    (_$RatingsCollection,),
    RatingPatchBuilder<Rating>,
    RatingFilterBuilderRoot,
    RatingOrderByBuilder,
    RatingAggregateBuilderRoot
  >
  get ratings => FirestoreCollection(
    query: firestore.collection('ratings'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Rating.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: RatingPatchBuilder<Rating>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: RatingFilterBuilderRoot(),
    orderByBuilderFunc: (context) => RatingOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        RatingAggregateBuilderRoot(context: context),
  );
}

/// Extension to add collections to `TransactionContext<AppSchema>`
extension $AppSchemaTransactionContext on TransactionContext<AppSchema> {
  /// Access lab_services collection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    LabService,
    (_$Lab_servicesCollection,),
    LabServicePatchBuilder<LabService>
  >
  get labServices =>
      TransactionCollection<
        AppSchema,
        LabService,
        (_$Lab_servicesCollection,),
        LabServicePatchBuilder<LabService>
      >(
        query: ref.collection('lab_services'),
        context: this,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) =>
            LabService.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: LabServicePatchBuilder<LabService>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access materials collection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    Material,
    (_$MaterialsCollection,),
    MaterialPatchBuilder<Material>
  >
  get materials =>
      TransactionCollection<
        AppSchema,
        Material,
        (_$MaterialsCollection,),
        MaterialPatchBuilder<Material>
      >(
        query: ref.collection('materials'),
        context: this,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) => Material.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: MaterialPatchBuilder<Material>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access materials_requests collection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    MaterialsRequest,
    (_$Materials_requestsCollection,),
    MaterialsRequestPatchBuilder<MaterialsRequest>
  >
  get materialsRequests =>
      TransactionCollection<
        AppSchema,
        MaterialsRequest,
        (_$Materials_requestsCollection,),
        MaterialsRequestPatchBuilder<MaterialsRequest>
      >(
        query: ref.collection('materials_requests'),
        context: this,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) =>
            MaterialsRequest.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: MaterialsRequestPatchBuilder<MaterialsRequest>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access portfolio_cases collection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    PortfolioCase,
    (_$Portfolio_casesCollection,),
    PortfolioCasePatchBuilder<PortfolioCase>
  >
  get portfolioCases =>
      TransactionCollection<
        AppSchema,
        PortfolioCase,
        (_$Portfolio_casesCollection,),
        PortfolioCasePatchBuilder<PortfolioCase>
      >(
        query: ref.collection('portfolio_cases'),
        context: this,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) =>
            PortfolioCase.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: PortfolioCasePatchBuilder<PortfolioCase>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access users collection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    User,
    (_$UsersCollection,),
    UserPatchBuilder<User>
  >
  get users =>
      TransactionCollection<
        AppSchema,
        User,
        (_$UsersCollection,),
        UserPatchBuilder<User>
      >(
        query: ref.collection('users'),
        context: this,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) => User.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: UserPatchBuilder<User>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access labwork_requests collection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    LabworkRequest,
    (_$Labwork_requestsCollection,),
    LabworkRequestPatchBuilder<LabworkRequest>
  >
  get labworkRequests =>
      TransactionCollection<
        AppSchema,
        LabworkRequest,
        (_$Labwork_requestsCollection,),
        LabworkRequestPatchBuilder<LabworkRequest>
      >(
        query: ref.collection('labwork_requests'),
        context: this,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) =>
            LabworkRequest.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: LabworkRequestPatchBuilder<LabworkRequest>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access ratings collection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    Rating,
    (_$RatingsCollection,),
    RatingPatchBuilder<Rating>
  >
  get ratings =>
      TransactionCollection<
        AppSchema,
        Rating,
        (_$RatingsCollection,),
        RatingPatchBuilder<Rating>
      >(
        query: ref.collection('ratings'),
        context: this,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) => Rating.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: RatingPatchBuilder<Rating>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );
}

/// Transaction document class for materials_requests collection
extension $AppSchemaMaterials_requestsTransactionDocument
    on
        TransactionDocument<
          AppSchema,
          MaterialsRequest,
          (_$Materials_requestsCollection,),
          MaterialsRequestPatchBuilder<MaterialsRequest>
        > {
  /// Access bids subcollection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    Bid,
    (_$Materials_requestsCollection, _$BidsCollection),
    BidPatchBuilder<Bid>
  >
  get bids =>
      TransactionCollection<
        AppSchema,
        Bid,
        (_$Materials_requestsCollection, _$BidsCollection),
        BidPatchBuilder<Bid>
      >(
        query: ref.collection('bids'),
        context: context,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) => Bid.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: BidPatchBuilder<Bid>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access messages subcollection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    Message,
    (_$Materials_requestsCollection, _$MessagesCollection),
    MessagePatchBuilder<Message>
  >
  get messages =>
      TransactionCollection<
        AppSchema,
        Message,
        (_$Materials_requestsCollection, _$MessagesCollection),
        MessagePatchBuilder<Message>
      >(
        query: ref.collection('messages'),
        context: context,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) => Message.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: MessagePatchBuilder<Message>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );
}

/// Transaction document class for labwork_requests collection
extension $AppSchemaLabwork_requestsTransactionDocument
    on
        TransactionDocument<
          AppSchema,
          LabworkRequest,
          (_$Labwork_requestsCollection,),
          LabworkRequestPatchBuilder<LabworkRequest>
        > {
  /// Access bids subcollection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    Bid,
    (_$Labwork_requestsCollection, _$BidsCollection),
    BidPatchBuilder<Bid>
  >
  get bids =>
      TransactionCollection<
        AppSchema,
        Bid,
        (_$Labwork_requestsCollection, _$BidsCollection),
        BidPatchBuilder<Bid>
      >(
        query: ref.collection('bids'),
        context: context,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) => Bid.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: BidPatchBuilder<Bid>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );

  /// Access messages subcollection
  @pragma('vm:prefer-inline')
  TransactionCollection<
    AppSchema,
    Message,
    (_$Labwork_requestsCollection, _$MessagesCollection),
    MessagePatchBuilder<Message>
  >
  get messages =>
      TransactionCollection<
        AppSchema,
        Message,
        (_$Labwork_requestsCollection, _$MessagesCollection),
        MessagePatchBuilder<Message>
      >(
        query: ref.collection('messages'),
        context: context,
        toJson: (value) => (value.toJson() as Map<String, dynamic>),
        fromJson: (value) => Message.fromJson((value as Map<String, dynamic>)),
        documentIdField: 'id',
        patchBuilder: MessagePatchBuilder<Message>(
          toJson: (value) => (value.toJson() as Map<String, dynamic>),
        ),
      );
}

/// Document class for materials_requests collection
extension $AppSchemaMaterials_requestsDocument
    on
        FirestoreDocument<
          AppSchema,
          MaterialsRequest,
          (_$Materials_requestsCollection,),
          MaterialsRequestPatchBuilder<MaterialsRequest>
        > {
  /// Access bids subcollection
  FirestoreCollection<
    AppSchema,
    Bid,
    (_$Materials_requestsCollection, _$BidsCollection),
    BidPatchBuilder<Bid>,
    BidFilterBuilderRoot,
    BidOrderByBuilder,
    BidAggregateBuilderRoot
  >
  get bids => FirestoreCollection(
    query: ref.collection('bids'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Bid.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: BidPatchBuilder<Bid>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: BidFilterBuilderRoot(),
    orderByBuilderFunc: (context) => BidOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        BidAggregateBuilderRoot(context: context),
  );

  /// Access messages subcollection
  FirestoreCollection<
    AppSchema,
    Message,
    (_$Materials_requestsCollection, _$MessagesCollection),
    MessagePatchBuilder<Message>,
    MessageFilterBuilderRoot,
    MessageOrderByBuilder,
    MessageAggregateBuilderRoot
  >
  get messages => FirestoreCollection(
    query: ref.collection('messages'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Message.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MessagePatchBuilder<Message>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: MessageFilterBuilderRoot(),
    orderByBuilderFunc: (context) => MessageOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        MessageAggregateBuilderRoot(context: context),
  );
}

/// Document class for labwork_requests collection
extension $AppSchemaLabwork_requestsDocument
    on
        FirestoreDocument<
          AppSchema,
          LabworkRequest,
          (_$Labwork_requestsCollection,),
          LabworkRequestPatchBuilder<LabworkRequest>
        > {
  /// Access bids subcollection
  FirestoreCollection<
    AppSchema,
    Bid,
    (_$Labwork_requestsCollection, _$BidsCollection),
    BidPatchBuilder<Bid>,
    BidFilterBuilderRoot,
    BidOrderByBuilder,
    BidAggregateBuilderRoot
  >
  get bids => FirestoreCollection(
    query: ref.collection('bids'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Bid.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: BidPatchBuilder<Bid>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: BidFilterBuilderRoot(),
    orderByBuilderFunc: (context) => BidOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        BidAggregateBuilderRoot(context: context),
  );

  /// Access messages subcollection
  FirestoreCollection<
    AppSchema,
    Message,
    (_$Labwork_requestsCollection, _$MessagesCollection),
    MessagePatchBuilder<Message>,
    MessageFilterBuilderRoot,
    MessageOrderByBuilder,
    MessageAggregateBuilderRoot
  >
  get messages => FirestoreCollection(
    query: ref.collection('messages'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Message.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MessagePatchBuilder<Message>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
    filterBuilder: MessageFilterBuilderRoot(),
    orderByBuilderFunc: (context) => MessageOrderByBuilder(context: context),
    aggregateBuilderFunc: (context) =>
        MessageAggregateBuilderRoot(context: context),
  );
}

/// Extension to add collections to BatchContext<AppSchema>
extension $AppSchemaBatchContextExtensions on BatchContext<AppSchema> {
  /// Access lab_services collection
  BatchCollection<
    AppSchema,
    LabService,
    (_$Lab_servicesCollection,),
    LabServicePatchBuilder<LabService>
  >
  get labServices => BatchCollection(
    context: this,
    collection: firestoreInstance.collection('lab_services'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => LabService.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: LabServicePatchBuilder<LabService>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access materials collection
  BatchCollection<
    AppSchema,
    Material,
    (_$MaterialsCollection,),
    MaterialPatchBuilder<Material>
  >
  get materials => BatchCollection(
    context: this,
    collection: firestoreInstance.collection('materials'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Material.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MaterialPatchBuilder<Material>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access materials_requests collection
  BatchCollection<
    AppSchema,
    MaterialsRequest,
    (_$Materials_requestsCollection,),
    MaterialsRequestPatchBuilder<MaterialsRequest>
  >
  get materialsRequests => BatchCollection(
    context: this,
    collection: firestoreInstance.collection('materials_requests'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) =>
        MaterialsRequest.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MaterialsRequestPatchBuilder<MaterialsRequest>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access portfolio_cases collection
  BatchCollection<
    AppSchema,
    PortfolioCase,
    (_$Portfolio_casesCollection,),
    PortfolioCasePatchBuilder<PortfolioCase>
  >
  get portfolioCases => BatchCollection(
    context: this,
    collection: firestoreInstance.collection('portfolio_cases'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) =>
        PortfolioCase.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: PortfolioCasePatchBuilder<PortfolioCase>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access users collection
  BatchCollection<AppSchema, User, (_$UsersCollection,), UserPatchBuilder<User>>
  get users => BatchCollection(
    context: this,
    collection: firestoreInstance.collection('users'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => User.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: UserPatchBuilder<User>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access labwork_requests collection
  BatchCollection<
    AppSchema,
    LabworkRequest,
    (_$Labwork_requestsCollection,),
    LabworkRequestPatchBuilder<LabworkRequest>
  >
  get labworkRequests => BatchCollection(
    context: this,
    collection: firestoreInstance.collection('labwork_requests'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) =>
        LabworkRequest.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: LabworkRequestPatchBuilder<LabworkRequest>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access ratings collection
  BatchCollection<
    AppSchema,
    Rating,
    (_$RatingsCollection,),
    RatingPatchBuilder<Rating>
  >
  get ratings => BatchCollection(
    context: this,
    collection: firestoreInstance.collection('ratings'),
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Rating.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: RatingPatchBuilder<Rating>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );
}

/// Batch document class for materials_requests collection
extension $AppSchemaMaterials_requestsBatchDocument
    on
        BatchDocument<
          AppSchema,
          MaterialsRequest,
          (_$Materials_requestsCollection,),
          MaterialsRequestPatchBuilder<MaterialsRequest>
        > {
  /// Access bids subcollection
  @pragma('vm:prefer-inline')
  BatchCollection<
    AppSchema,
    Bid,
    (_$Materials_requestsCollection, _$BidsCollection),
    BidPatchBuilder<Bid>
  >
  get bids => getBatchCollection(
    parent: this,
    name: 'bids',
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Bid.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: BidPatchBuilder<Bid>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access messages subcollection
  @pragma('vm:prefer-inline')
  BatchCollection<
    AppSchema,
    Message,
    (_$Materials_requestsCollection, _$MessagesCollection),
    MessagePatchBuilder<Message>
  >
  get messages => getBatchCollection(
    parent: this,
    name: 'messages',
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Message.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MessagePatchBuilder<Message>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );
}

/// Batch document class for labwork_requests collection
extension $AppSchemaLabwork_requestsBatchDocument
    on
        BatchDocument<
          AppSchema,
          LabworkRequest,
          (_$Labwork_requestsCollection,),
          LabworkRequestPatchBuilder<LabworkRequest>
        > {
  /// Access bids subcollection
  @pragma('vm:prefer-inline')
  BatchCollection<
    AppSchema,
    Bid,
    (_$Labwork_requestsCollection, _$BidsCollection),
    BidPatchBuilder<Bid>
  >
  get bids => getBatchCollection(
    parent: this,
    name: 'bids',
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Bid.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: BidPatchBuilder<Bid>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );

  /// Access messages subcollection
  @pragma('vm:prefer-inline')
  BatchCollection<
    AppSchema,
    Message,
    (_$Labwork_requestsCollection, _$MessagesCollection),
    MessagePatchBuilder<Message>
  >
  get messages => getBatchCollection(
    parent: this,
    name: 'messages',
    toJson: (value) => (value.toJson() as Map<String, dynamic>),
    fromJson: (value) => Message.fromJson((value as Map<String, dynamic>)),
    documentIdField: 'id',
    patchBuilder: MessagePatchBuilder<Message>(
      toJson: (value) => (value.toJson() as Map<String, dynamic>),
    ),
  );
}
