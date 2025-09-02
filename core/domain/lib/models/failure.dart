
class Failure {
  final int code; // 200 , 400, 404, 500, etc.
  final String message; 
  Failure(this.code,this.message);
}