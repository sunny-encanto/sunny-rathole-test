import '../../../core/network/api_client.dart';

class AuthRepository {
  final ApiClient _apiClient = ApiClient();
  // _apiClient
  //     .setHeaders({'Authorization': 'Bearer ${PrefUtils.getToken()}'});

  // Future<LoginModel> login(
  //     {required String email, required String password}) async {
  //   try {
  //     Map<String, dynamic> requestData = {
  //       'email': email,
  //       'password': password,
  //     };
  //     Response response =
  //     await _apiClient.post(ApiConstant.login, data: requestData);
  //     var responseData = await response.data;
  //     LoginModel model = LoginModel.fromJson(responseData);
  //     return model;
  //   } on DioException catch (e) {
  //     String message = e.response?.data['message'] ?? 'Unknown error';
  //     throw message;
  //   } catch (e) {
  //     Logger.log('Error during login', e.toString());
  //     throw Exception(' Opps! Something went wrong');
  //   }
  // }
}
