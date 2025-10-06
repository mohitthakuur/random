class ClientModel {
  final int id;
  final String displayName;
  final String? name;
  final String? image;

  ClientModel({
    required this.id,
    required this.displayName,
    this.name,
    this.image,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'],
      displayName: json['display_name'],
      name: json['name'],
      image: json['image'],
    );
  }
}

class ClientDetailsModel {
  final int id;
  final String isClient;
  final String displayName;
  final String? mobile;
  final String? name;
  final String? email;
  final String? username;
  final String? address;
  final int? state;
  final int? district;
  final int? city;
  final bool favorite;
  final int status;
  final String? image;
  final String? description;

  ClientDetailsModel({
    required this.id,
    required this.isClient,
    required this.displayName,
    this.mobile,
    this.name,
    this.email,
    this.username,
    this.address,
    this.state,
    this.district,
    this.city,
    required this.favorite,
    required this.status,
    this.image,
    this.description,
  });

  factory ClientDetailsModel.fromJson(Map<String, dynamic> json) {
    return ClientDetailsModel(
      id: json['id'],
      isClient: json['is_client'],
      displayName: json['display_name'],
      mobile: json['mobile'],
      name: json['name'],
      email: json['email'],
      username: json['username'],
      address: json['address'],
      state: json['state'],
      district: json['district'],
      city: json['city'],
      favorite: json['favorite'] ?? false,
      status: json['status'],
      image: json['image'],
      description: json['description'],
    );
  }
}