class Student {
  final String id;
  final String firstName;
  final String middleName;
  final String lastName;
  final int age;
  final String bloodGroup;
  final String address;
  final String email;
  final String phoneNumber;

  Student({
    required this.id,
    required this.firstName,
    this.middleName = '',
    required this.lastName,
    required this.age,
    required this.bloodGroup,
    required this.address,
    required this.email,
    required this.phoneNumber,
  });

  String _formatNamePart(String namePart) {
    if (namePart.isEmpty) return '';
    return namePart[0].toUpperCase() + namePart.substring(1).toLowerCase();
  }

  String get fullName {
    final fName = _formatNamePart(firstName);
    final mName = _formatNamePart(middleName);
    final lName = _formatNamePart(lastName);

    return mName.isEmpty ? '$fName $lName' : '$fName $mName $lName';
  }

  String get initials {
    final fInitial = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final lInitial = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$fInitial$lInitial';
  }

  Student copyWith({
    String? id,
    String? firstName,
    String? middleName,
    String? lastName,
    int? age,
    String? bloodGroup,
    String? address,
    String? email,
    String? phoneNumber,
  }) {
    return Student(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      age: age ?? this.age,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      address: address ?? this.address,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
