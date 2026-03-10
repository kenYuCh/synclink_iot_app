class ResponseAPI {
  final bool success;
  final String message;
  dynamic data;
  ResponseAPI({required this.success, required this.message, this.data});

  factory ResponseAPI.fromJson(Map<String, dynamic> json) {
    return ResponseAPI(
      success: json['success'],
      message: json['message'],
      data: json['data'],
    );
  }
  Map<String, dynamic> toJson() {
    return {'success': success, 'message': message, 'data': data};
  }
}
