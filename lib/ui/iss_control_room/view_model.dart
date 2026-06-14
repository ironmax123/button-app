import 'package:button_app/model/iss/model.dart';
import 'package:button_app/provider/iss/provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final issControlRoomViewModelProvider = FutureProvider.autoDispose<IssPosition>(
  (ref) async {
    return ref.read(issProvider).fetch();
  },
);
