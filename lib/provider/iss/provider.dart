import 'package:button_app/model/iss/model.dart';
import 'package:button_app/provider/dio/provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'provider.g.dart';

@riverpod
class IssNotifier extends _$IssNotifier {
  @override
  void build() {}

  Future<IssPosition> fetch() async {
    final response = await ref.read(apiClientProvider).get('/satellites/25544');
    return IssPosition.fromJson(response.data as Map<String, dynamic>);
  }
}
