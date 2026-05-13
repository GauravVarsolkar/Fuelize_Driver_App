
import 'package:hive/hive.dart';
part 'otp_details.g.dart';

@HiveType(typeId: 10)
class OtpDetails{
  @HiveField(0)
  final String? message;
  @HiveField(1)
  final int? otp;

  OtpDetails({
    this.message,
    this.otp

});

  @override
  String toString() {
    return 'OtpDetails{message: $message,otp: $otp}';
  }

  factory OtpDetails.fromMap(Map<String, dynamic> json) {
    return OtpDetails(
      message: json['message'],
      otp: json['otp']
    );
  }



}
