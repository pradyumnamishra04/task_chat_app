// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comments_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CommentsResponseModel _$CommentsResponseModelFromJson(
  Map<String, dynamic> json,
) {
  return _CommentsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$CommentsResponseModel {
  List<CommentModel> get comments => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get skip => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;

  /// Serializes this CommentsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CommentsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CommentsResponseModelCopyWith<CommentsResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentsResponseModelCopyWith<$Res> {
  factory $CommentsResponseModelCopyWith(
    CommentsResponseModel value,
    $Res Function(CommentsResponseModel) then,
  ) = _$CommentsResponseModelCopyWithImpl<$Res, CommentsResponseModel>;
  @useResult
  $Res call({List<CommentModel> comments, int total, int skip, int limit});
}

/// @nodoc
class _$CommentsResponseModelCopyWithImpl<
  $Res,
  $Val extends CommentsResponseModel
>
    implements $CommentsResponseModelCopyWith<$Res> {
  _$CommentsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CommentsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? comments = null,
    Object? total = null,
    Object? skip = null,
    Object? limit = null,
  }) {
    return _then(
      _value.copyWith(
            comments: null == comments
                ? _value.comments
                : comments // ignore: cast_nullable_to_non_nullable
                      as List<CommentModel>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            skip: null == skip
                ? _value.skip
                : skip // ignore: cast_nullable_to_non_nullable
                      as int,
            limit: null == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CommentsResponseModelImplCopyWith<$Res>
    implements $CommentsResponseModelCopyWith<$Res> {
  factory _$$CommentsResponseModelImplCopyWith(
    _$CommentsResponseModelImpl value,
    $Res Function(_$CommentsResponseModelImpl) then,
  ) = __$$CommentsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CommentModel> comments, int total, int skip, int limit});
}

/// @nodoc
class __$$CommentsResponseModelImplCopyWithImpl<$Res>
    extends
        _$CommentsResponseModelCopyWithImpl<$Res, _$CommentsResponseModelImpl>
    implements _$$CommentsResponseModelImplCopyWith<$Res> {
  __$$CommentsResponseModelImplCopyWithImpl(
    _$CommentsResponseModelImpl _value,
    $Res Function(_$CommentsResponseModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CommentsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? comments = null,
    Object? total = null,
    Object? skip = null,
    Object? limit = null,
  }) {
    return _then(
      _$CommentsResponseModelImpl(
        comments: null == comments
            ? _value._comments
            : comments // ignore: cast_nullable_to_non_nullable
                  as List<CommentModel>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        skip: null == skip
            ? _value.skip
            : skip // ignore: cast_nullable_to_non_nullable
                  as int,
        limit: null == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentsResponseModelImpl implements _CommentsResponseModel {
  const _$CommentsResponseModelImpl({
    required final List<CommentModel> comments,
    required this.total,
    required this.skip,
    required this.limit,
  }) : _comments = comments;

  factory _$CommentsResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentsResponseModelImplFromJson(json);

  final List<CommentModel> _comments;
  @override
  List<CommentModel> get comments {
    if (_comments is EqualUnmodifiableListView) return _comments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_comments);
  }

  @override
  final int total;
  @override
  final int skip;
  @override
  final int limit;

  @override
  String toString() {
    return 'CommentsResponseModel(comments: $comments, total: $total, skip: $skip, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentsResponseModelImpl &&
            const DeepCollectionEquality().equals(other._comments, _comments) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.skip, skip) || other.skip == skip) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_comments),
    total,
    skip,
    limit,
  );

  /// Create a copy of CommentsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentsResponseModelImplCopyWith<_$CommentsResponseModelImpl>
  get copyWith =>
      __$$CommentsResponseModelImplCopyWithImpl<_$CommentsResponseModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentsResponseModelImplToJson(this);
  }
}

abstract class _CommentsResponseModel implements CommentsResponseModel {
  const factory _CommentsResponseModel({
    required final List<CommentModel> comments,
    required final int total,
    required final int skip,
    required final int limit,
  }) = _$CommentsResponseModelImpl;

  factory _CommentsResponseModel.fromJson(Map<String, dynamic> json) =
      _$CommentsResponseModelImpl.fromJson;

  @override
  List<CommentModel> get comments;
  @override
  int get total;
  @override
  int get skip;
  @override
  int get limit;

  /// Create a copy of CommentsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommentsResponseModelImplCopyWith<_$CommentsResponseModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
