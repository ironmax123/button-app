import 'package:button_app/model/iss/model.dart';
import 'package:button_app/provider/dio/provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final issProvider = Provider<IssNotifier>((ref) => IssNotifier(ref));

class IssNotifier {
  final Ref _ref;

  const IssNotifier(this._ref);

  Future<IssPosition> fetch() async {
    final response = await _ref
        .read(apiClientProvider)
        .get('/satellites/25544');
    return IssPosition.fromJson(response.data as Map<String, dynamic>);
  }
}
