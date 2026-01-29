// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comments_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentsResponseModelImpl _$$CommentsResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$CommentsResponseModelImpl(
  comments: (json['comments'] as List<dynamic>)
      .map((e) => CommentModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  skip: (json['skip'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
);

Map<String, dynamic> _$$CommentsResponseModelImplToJson(
  _$CommentsResponseModelImpl instance,
) => <String, dynamic>{
  'comments': instance.comments,
  'total': instance.total,
  'skip': instance.skip,
  'limit': instance.limit,
};
