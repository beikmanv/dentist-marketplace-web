import 'dart:convert';
import 'dart:io';

import 'package:googleapis_auth/auth_io.dart';
import 'package:googleapis/firestore/v1.dart';
import 'configuration.dart';
import 'material.dart';

final projectId = Configurations.firebaseConfig['projectId'];
final databasePath = 'projects/$projectId/databases/(default)';

String _buildDocumentPath({required String collection, required String id}) =>
    '$databasePath/documents/$collection/$id';

// Use service account credentials to get an authenticated and auto refreshing
// client.
Future<AuthClient> _obtainAuthenticatedClient() async {
  final fullFilePath =
      '${Directory.current.path}/assets/googleServiceAccount.json';
  final file = File(fullFilePath);
  final raw = jsonDecode(await file.readAsString());
  final accountCredentials = ServiceAccountCredentials.fromJson(raw);
  final scopes = ['https://www.googleapis.com/auth/datastore'];

  final AuthClient client = await clientViaServiceAccount(
    accountCredentials,
    scopes,
  );

  return client;
}

/// Batch write local catalog to database

Future<void> _seedToFirestore(List<Material> materials) async {
  stdout.writeln('Initializing database...');

  final client = await _obtainAuthenticatedClient();
  final api = FirestoreApi(client);
  List<Write> requests = [];

  stdout.writeln('Writing materials to database...');

  const batchLimit = 500;
  int opCount = 0;
  int batchIndex = 0;

  commit() async {
    await api.projects.databases.documents.batchWrite(
      BatchWriteRequest(writes: requests),
      databasePath,
    );
    stdout.write('\rSeeded ${requests.length} items of batch $batchIndex');
    requests = [];
    batchIndex++;
  }

  for (var m in materials) {
    requests.add(
      Write(
        update: Document(
          name: _buildDocumentPath(collection: 'materials', id: m.id),
          fields: toFields(m.toJson()),
        ),
        // Upsert
        currentDocument: Precondition(exists: null),
      ),
    );

    stdout.write('\rAdded ${opCount + 1}/${materials.length} items');

    if (requests.length >= batchLimit) {
      commit();
    }

    opCount++;
  }

  if (opCount > 0) {
    commit();
  }

  stdout.writeln(
    '\nFinished seeding Firestore with batch writes. Closing connection...',
  );
  client.close();
}

Future<void> main(List<String> args) async {
  final fullFilePath =
      '${Directory.current.path}/assets/material_categories.json';
  stdout.writeln('Reading data from: $fullFilePath');

  final file = File(fullFilePath);
  final raw = jsonDecode(await file.readAsString());

  final flat = flatten(raw);
  stdout.writeln('Flattened count: ${flat.length}');

  await _seedToFirestore(flat);

  stdout.writeln('Done seeding Firebase /materials');
}
