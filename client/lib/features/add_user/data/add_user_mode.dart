// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AddUserModel {
  String? error;
  String? message;
  int? success;
  AddUserModel({
    this.error,
    this.message,
    this.success,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': error,
      'message': message,
      'success': success,
    };
  }

  factory AddUserModel.fromMap(Map<String, dynamic> map) {
    return AddUserModel(
      error: map['error'] != null ? map['error'] as String : null,
      message: map['message'] != null ? map['message'] as String : null,
      success: map['success'] != null ? map['success'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory AddUserModel.fromJson(String source) =>
      AddUserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'AddUserModel(error: $error, message: $message, success: $success)';
}
