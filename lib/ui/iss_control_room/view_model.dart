import 'package:button_app/model/iss/model.dart';
import 'package:button_app/provider/iss/provider.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'view_model.freezed.dart';
part 'view_model.g.dart';

@freezed
abstract class IssControlRoomState with _$IssControlRoomState {
  const factory IssControlRoomState({required IssPosition position}) =
      _IssControlRoomState;
}

@riverpod
class IssControlRoomViewModel extends _$IssControlRoomViewModel {
  @override
  Future<IssControlRoomState> build() async {
    return _fetch();
  }

  Future<void> reload() async {
    state = const AsyncLoading<IssControlRoomState>();
    state = await AsyncValue.guard(_fetch);
  }

  Future<IssControlRoomState> _fetch() async {
    final position = await ref.read(issProvider.notifier).fetch();
    return IssControlRoomState(position: position);
  }
}
