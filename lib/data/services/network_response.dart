class NetworkResponse {
  final bool isSuccess;
  final int statusCode;
  final Map<String, dynamic>? responseData;
  final String errorMsg;

  NetworkResponse({
    required this.isSuccess,
    required this.statusCode,
    this.errorMsg = 'Something went Wrong',
    this.responseData,
  });
}
