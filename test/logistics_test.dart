import 'package:first_app/logistics/data/logistics_store.dart';
import 'package:first_app/logistics/logistics_app.dart';
import 'package:first_app/logistics/models/shipment.dart';
import 'package:first_app/logistics/models/vehicle.dart';
import 'package:first_app/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _loginButton = find.widgetWithText(ElevatedButton, 'Đăng nhập');

Future<void> _login(WidgetTester tester) async {
  await tester.enterText(
    find.byKey(const Key('login-email')),
    AuthService.demoEmail,
  );
  await tester.enterText(
    find.byKey(const Key('login-password')),
    AuthService.demoPassword,
  );
  await tester.tap(_loginButton);
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Login shows validation and wrong-credential errors', (
    tester,
  ) async {
    await tester.pumpWidget(const LogisticsApp());

    await tester.tap(_loginButton);
    await tester.pump();
    expect(find.text('Vui lòng nhập email'), findsOneWidget);
    expect(find.text('Vui lòng nhập mật khẩu'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('login-email')), 'a@b.com');
    await tester.enterText(
      find.byKey(const Key('login-password')),
      'wrongpass',
    );
    await tester.tap(_loginButton);
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Email hoặc mật khẩu không đúng'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Login opens dashboard, then shipments tab and detail', (
    tester,
  ) async {
    await tester.pumpWidget(const LogisticsApp());
    await _login(tester);

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Xin chào, ${AuthService.demoEmail}'), findsOneWidget);

    await tester.tap(find.text('Vận đơn').last);
    await tester.pumpAndSettle();
    expect(find.text('VD00001'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Thái Nguyên');
    await tester.pump();
    expect(find.text('VD00004'), findsOneWidget);
    expect(find.text('VD00001'), findsNothing);

    await tester.tap(find.text('VD00004'));
    await tester.pumpAndSettle();
    expect(find.text('Vận đơn VD00004'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Bắt đầu vận chuyển'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Bắt đầu vận chuyển'), findsOneWidget);
  });

  test('Store keeps vehicle status in sync with shipments', () {
    final store = LogisticsStore();
    final pending = store.shipments.firstWhere((s) => s.code == 'VD00004');
    final truck = store.vehicleByPlate('30H-678.90')!;
    expect(truck.status, VehicleStatus.available);

    store.assignVehicle(pending, truck.plate);
    store.updateStatus(pending, ShipmentStatus.inTransit);
    expect(truck.status, VehicleStatus.onTrip);

    store.updateStatus(pending, ShipmentStatus.delivered);
    expect(truck.status, VehicleStatus.available);
    expect(store.nextCode(), 'VD00006');
  });
}
