import 'package:shop/constants/index.dart';
import 'package:shop/utils/dio_request.dart';
import 'package:shop/viewmodels/home.dart';

Future<GoodsDetailsItems> getGuessListAPI(Map<String, dynamic> params) async {
  return GoodsDetailsItems.fromJSON(
    await dioRequest.get(HttpConstants.guessList, params: params),
  );
}
