import 'package:freezed_annotation/freezed_annotation.dart';
import '../comment_model/comment_model.dart';

part 'comments_response_model.freezed.dart';
part 'comments_response_model.g.dart';

@freezed
class CommentsResponseModel with _$CommentsResponseModel {
  const factory CommentsResponseModel({
    required List<CommentModel> comments,
    required int total,
    required int skip,
    required int limit,
  }) = _CommentsResponseModel;

  factory CommentsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CommentsResponseModelFromJson(json);
}
