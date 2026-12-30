import 'package:civpath/app/app_providers.dart';
import 'package:civpath/app/civpath_app.dart';
import 'package:civpath/core/storage/local_storage_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Civpath shell opens Settings and shows theme choices', (
    tester,
  ) async {
    await tester.pumpWidget(
      CivpathApp(providers: AppProviders(storage: MemoryLocalStorageService())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Civpath'), findsOneWidget);
    expect(find.text('Your guide to citizen services'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('System default'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('theme-mode-picker')));
    await tester.pumpAndSettle();
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
  });
}
