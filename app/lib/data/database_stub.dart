// Web executor: sqlite wasm via drift_flutter worker.
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:drift/isolate.dart';

QueryExecutor openConnection() => driftDatabase(
      name: 'cardvault',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );

QueryExecutor openInMemory() => openConnection();
