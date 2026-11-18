import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rick_and_morty_flutter_3/common/app_colors.dart';
import 'package:rick_and_morty_flutter_3/core/platform/network_info.dart';
import 'package:rick_and_morty_flutter_3/feature/presentation/bloc/person_list_cubit/person_list_cubit.dart';
import 'package:rick_and_morty_flutter_3/locator_service.dart' as di;
import 'package:rick_and_morty_flutter_3/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await di.init();
    await di.sl.unregister<NetworkInfo>();
    di.sl.registerSingleton<NetworkInfo>(_OfflineNetworkInfo());
  });

  tearDown(() => di.sl.reset());

  testWidgets('Shows a cache failure on the first offline launch',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Characters'), findsOneWidget);
    expect(find.text(CACHED_FAILURE_MESSAGE), findsOneWidget);
    final scaffold = tester.element(find.byType(Scaffold));
    expect(
        Theme.of(scaffold).scaffoldBackgroundColor, AppColors.mainBackground);
  });
}

class _OfflineNetworkInfo implements NetworkInfo {
  @override
  Future<bool> get isConnected async => false;
}
