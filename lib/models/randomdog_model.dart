class RandomDogModel {
  final String message;
  final String status;

  // Constructor
  RandomDogModel({required this.message, required this.status});

  // Método para convertir el JSON a un objeto RandomDogModel
  factory RandomDogModel.fromJson(Map<String, dynamic> json) {
    return RandomDogModel(
      message: json['message'],
      status: json['status'],
    );
  }

  // Método para convertir un objeto RandomDog a un JSON
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'status': status,
    };
  }
}