class UpdateStatusBody {
  String? token;
  int orderId;
  String status;
  String? otp;
  String method = 'put';

  UpdateStatusBody({this.token, required this.orderId, required this.status, this.otp, required this.method});

  factory UpdateStatusBody.fromJson(Map<String, dynamic> json) => UpdateStatusBody(
      token : json['token'],
      orderId : json['order_id'],
      status : json['status'],
      otp : json['otp'],
      method : json['_method']

  );

  Map<String, dynamic> toJson() => {
    "token" : token,
    "order_id" : orderId,
    "status" : status,
    "otp" : otp,
    "_method" : method
  };
}
