import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:office_room_ai/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:office_room_ai/services/shared_preferences_service.dart';

void main() {
  testWidgets('App starts and shows Home tab', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(
            SharedPreferencesService(sharedPreferences),
          ),
        ],
        child: const OfficeRoomAIApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Workspace Studio'), findsWidgets);
    expect(find.text('Design a smarter office.'), findsOneWidget);
  });
}
