class LoginModel {
    // final String? accessToken;
    // final String? refreshToken;
     final RefreshTokenModel? token;
    final int? id;
    final String? username;
    final String? email;
    final String? firstName;
    final String? lastName;
    final String? gender;
    final String? image;

    LoginModel({
        // this.accessToken,
        // this.refreshToken,
        this.token,
        this.id,
        this.username,
        this.email,
        this.firstName,
        this.lastName,
        this.gender,
        this.image,
    });

    factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        // accessToken: json["accessToken"],
        // refreshToken: json["refreshToken"],
        token: RefreshTokenModel.fromJson(json),
        id: json["id"],
        username: json["username"],
        email: json["email"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        gender: json["gender"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "accessToken": token?.accessToken,
        "refreshToken": token?.refreshToken,
        "id": id,
        "username": username,
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "gender": gender,
        "image": image,
    };
}

class RefreshTokenModel {
    final String? accessToken;
    final String? refreshToken;

    RefreshTokenModel({
        this.accessToken,
        this.refreshToken,
    });

    factory RefreshTokenModel.fromJson(Map<String, dynamic> json) => RefreshTokenModel(
        accessToken: json["accessToken"],
        refreshToken: json["refreshToken"],
    );

    Map<String, dynamic> toJson() => {
        "accessToken": accessToken,
        "refreshToken": refreshToken,
    };
}
