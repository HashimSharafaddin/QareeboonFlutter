import '../utils/serializable.dart';

class RequestObj<T extends Serializable> {
  T value;
  RequestObj({required this.value});

  factory RequestObj.fromJson(
      Map<String, dynamic> json, Function(Map<String, dynamic>) create) {
    return RequestObj<T>(value: json["Value"]);
  }

  Map<String, dynamic> toJson() => {
        "Value": value.toJson(),
      };
}
