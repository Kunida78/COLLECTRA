import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tcg_inventory/main.dart';

void main() {
  testWidgets('app boots to catalog-loading screen', (tester) async {
    // BootstrapGate renders immediately; the Supabase/catalog work happens
    // asynchronously, so we only assert the loading UI shell.
    await tester.pumpWidget(
      const ProviderScope(child: InventoryApp()),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
