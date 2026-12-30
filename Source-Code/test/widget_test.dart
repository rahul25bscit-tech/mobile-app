import 'package:civpath/app/app_providers.dart';
import 'package:civpath/app/civpath_app.dart';
import 'package:civpath/core/storage/local_storage_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher
      ..textScaleFactorTestValue = 1
      ..platformBrightnessTestValue = Brightness.light;
  });

  tearDown(() {
    TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher
      ..clearTextScaleFactorTestValue()
      ..clearPlatformBrightnessTestValue();
  });

  testWidgets('bottom tabs switch content and the top toggle persists theme', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final storage = MemoryLocalStorageService();
    await tester.pumpWidget(
      CivpathApp(providers: AppProviders(storage: storage)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Civpath'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Paths'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);

    await tester.tap(find.text('Paths'));
    await tester.pumpAndSettle();
    expect(find.text('Learning paths'), findsOneWidget);
    expect(find.byKey(const ValueKey('paths-content')), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Knowledge check'), findsOneWidget);
    expect(find.byKey(const ValueKey('quiz-content')), findsOneWidget);

    await tester.tap(find.text('Reference'));
    await tester.pumpAndSettle();
    expect(find.text('Quick reference'), findsOneWidget);
    expect(find.byKey(const ValueKey('reference-content')), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('learn-content')), findsOneWidget);

    await tester.tap(find.byTooltip('Switch to dark theme'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    expect(await storage.read('civpath.preferences.v1'), contains('dark'));
  });

  testWidgets('wide navigation switches to a rail', (tester) async {
    tester.view.physicalSize = const Size(1024, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      CivpathApp(providers: AppProviders(storage: MemoryLocalStorageService())),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    await tester.tap(find.text('Paths'));
    await tester.pumpAndSettle();
    expect(find.text('Learning paths'), findsOneWidget);
  });
}
