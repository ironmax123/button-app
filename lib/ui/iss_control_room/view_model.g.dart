// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IssControlRoomViewModel)
final issControlRoomViewModelProvider = IssControlRoomViewModelProvider._();

final class IssControlRoomViewModelProvider
    extends
        $AsyncNotifierProvider<IssControlRoomViewModel, IssControlRoomState> {
  IssControlRoomViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'issControlRoomViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$issControlRoomViewModelHash();

  @$internal
  @override
  IssControlRoomViewModel create() => IssControlRoomViewModel();
}

String _$issControlRoomViewModelHash() =>
    r'b5b116ec5c52d6d7c1b0442210ca6d6c3791a56b';

abstract class _$IssControlRoomViewModel
    extends $AsyncNotifier<IssControlRoomState> {
  FutureOr<IssControlRoomState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<IssControlRoomState>, IssControlRoomState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<IssControlRoomState>, IssControlRoomState>,
              AsyncValue<IssControlRoomState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
