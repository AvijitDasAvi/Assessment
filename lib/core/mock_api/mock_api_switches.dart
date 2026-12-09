import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mock_api_switches.freezed.dart';
part 'mock_api_switches.g.dart';

@freezed
abstract class MockApiSwitchState with _$MockApiSwitchState {
  const factory MockApiSwitchState({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool emptyResponse,
  }) = _MockApiSwitchState;
}

@Riverpod(keepAlive: true)
class MockApiSwitches extends _$MockApiSwitches {
  @override
  MockApiSwitchState build() => const MockApiSwitchState();

  void setFailNextLoad(bool value) =>
      state = state.copyWith(failNextLoad: value);

  void setFailNextSave(bool value) =>
      state = state.copyWith(failNextSave: value);

  void setEmptyResponse(bool value) =>
      state = state.copyWith(emptyResponse: value);

  bool get emptyResponse => state.emptyResponse;

  bool consumeLoadFailure() {
    if (!state.failNextLoad) return false;
    state = state.copyWith(failNextLoad: false);
    return true;
  }

  bool consumeSaveFailure() {
    if (!state.failNextSave) return false;
    state = state.copyWith(failNextSave: false);
    return true;
  }
}
