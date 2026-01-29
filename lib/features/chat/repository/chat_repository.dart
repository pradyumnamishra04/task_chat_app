import '../../../core/api/dio_client.dart';
import '../../../core/models/comments_response_model/comments_response_model.dart';

class ChatRepository {
  Future<String> fetchReceiverMessage() async {
    final response = await DioClient.dio.get("comments?limit=1");

    final model = CommentsResponseModel.fromJson(response.data);

    return model.comments.first.body;
  }
}
