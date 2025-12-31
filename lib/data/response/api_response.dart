
import 'package:tasty_trail/data/response/Status.dart';

class ApiResponse<T>{
  Status? status;
  T? data;
  String? message;

  ApiResponse(this.status, this.data, this.message);

  ApiResponse.loading() : status = Status.LOADING;
  ApiResponse.completed(data) : status = Status.COMPLETED;
  ApiResponse.error(message) : status = Status.ERROR;

  @override
  String toString() {
    return "status : $status \n message : $message \n data : $data";
  }
}
