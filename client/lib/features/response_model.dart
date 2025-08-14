// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ResponseModel {
  String? message;
  int? success;
  int? error;
  int? responseCode;
  ResponseModel({
    this.message,
    this.success,
    this.error,
    this.responseCode,
  });

  ResponseModel copyWith({
    String? message,
    int? success,
    int? error,
    int? responseCode,
  }) {
    return ResponseModel(
      message: message ?? this.message,
      success: success ?? this.success,
      error: error ?? this.error,
      responseCode: responseCode ?? this.responseCode,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'success': success,
      'error': error,
      'responseCode': responseCode,
    };
  }

  factory ResponseModel.fromMap(Map<String, dynamic> map) {
    return ResponseModel(
      message: map['message'] != null ? map['message'] as String : null,
      success: map['success'] != null ? map['success'] as int : null,
      error: map['error'] != null ? map['error'] as int : null,
      responseCode:
          map['responseCode'] != null ? map['responseCode'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ResponseModel.fromJson(String source) =>
      ResponseModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ResponseModel(message: $message, success: $success, error: $error, responseCode: $responseCode)';
  }

  @override
  bool operator ==(covariant ResponseModel other) {
    if (identical(this, other)) return true;

    return other.message == message &&
        other.success == success &&
        other.error == error &&
        other.responseCode == responseCode;
  }

  @override
  int get hashCode {
    return message.hashCode ^
        success.hashCode ^
        error.hashCode ^
        responseCode.hashCode;
  }
}
