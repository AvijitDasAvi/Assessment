// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_api_switches.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MockApiSwitches)
final mockApiSwitchesProvider = MockApiSwitchesProvider._();

final class MockApiSwitchesProvider
    extends $NotifierProvider<MockApiSwitches, MockApiSwitchState> {
  MockApiSwitchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockApiSwitchesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockApiSwitchesHash();

  @$internal
  @override
  MockApiSwitches create() => MockApiSwitches();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockApiSwitchState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockApiSwitchState>(value),
    );
  }
}

String _$mockApiSwitchesHash() => r'4f5e8d4bc25f3a84f73a9ccdd10cf2f46e7484eb';

abstract class _$MockApiSwitches extends $Notifier<MockApiSwitchState> {
  MockApiSwitchState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MockApiSwitchState, MockApiSwitchState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MockApiSwitchState, MockApiSwitchState>,
              MockApiSwitchState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
