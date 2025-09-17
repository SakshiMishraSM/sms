class StudentModel {
  int? studentId;
  String? studentCode;
  String? academicYear;
  String? admissionNumber;
  String? firstName;
  String? lastName;
  String? gender;
  String? dob;
  String? aadharNumber;
  int? classId;
  int? sectionId;
  String? className;
  String? sectionName;
  Null? group;
  int? rollNo;
  bool? isActive;
  String? admissionDate;
  String? mobileNumber;
  String? currentStreet;
  String? currentCity;
  String? currentState;
  String? currentPincode;
  String? currentCountry;
  String? permanentStreet;
  String? permanentCity;
  String? permanentState;
  String? permanentPincode;
  String? permanentCountry;
  bool? sameAsCurrentAddress;
  String? bloodGroup;
  String? fatherName;
  String? fatherOccupation;
  String? fatherIncome;
  String? fatherContact;
  String? motherName;
  String? motherOccupation;
  String? motherIncome;
  String? motherContact;
  String? guardianContact;
  String? guardianName;
  String? guardianAddress;
  String? previousSchool;
  String? previousGrade;
  bool? disabled;
  String? allergicToSomething;
  String? anyMeditationRegularly;
  int? transportId;
  int? busId;
  String? busNo;
  String? driverName;
  String? driverContact;
  bool? transportRequired;
  String? transportRoute;
  double? amount;
  bool? hostelRequired;
  double? hostelFees;
  String? religion;
  String? email;
  String? password;
  String? roles;

  StudentModel({
    this.studentId,
    this.studentCode,
    this.academicYear,
    this.admissionNumber,
    this.firstName,
    this.lastName,
    this.gender,
    this.dob,
    this.aadharNumber,
    this.classId,
    this.sectionId,
    this.className,
    this.sectionName,
    this.group,
    this.rollNo,
    this.isActive,
    this.admissionDate,
    this.mobileNumber,
    this.currentStreet,
    this.currentCity,
    this.currentState,
    this.currentPincode,
    this.currentCountry,
    this.permanentStreet,
    this.permanentCity,
    this.permanentState,
    this.permanentPincode,
    this.permanentCountry,
    this.sameAsCurrentAddress,
    this.bloodGroup,
    this.fatherName,
    this.fatherOccupation,
    this.fatherIncome,
    this.fatherContact,
    this.motherName,
    this.motherOccupation,
    this.motherIncome,
    this.motherContact,
    this.guardianContact,
    this.guardianName,
    this.guardianAddress,
    this.previousSchool,
    this.previousGrade,
    this.disabled,
    this.allergicToSomething,
    this.anyMeditationRegularly,
    this.transportId,
    this.busId,
    this.busNo,
    this.driverName,
    this.driverContact,
    this.transportRequired,
    this.transportRoute,
    this.amount,
    this.hostelRequired,
    this.hostelFees,
    this.religion,
    this.email,
    this.password,
    this.roles,
  });

  StudentModel.fromJson(Map<String, dynamic> json) {
    studentId = json['studentId'];
    studentCode = json['studentCode'];
    academicYear = json['academicYear'];
    admissionNumber = json['admissionNumber'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    gender = json['gender'];
    dob = json['dob'];
    aadharNumber = json['aadharNumber'];
    classId = json['classId'];
    sectionId = json['sectionId'];
    className = json['className'];
    sectionName = json['sectionName'];
    group = json['group'];
    rollNo = json['rollNo'];
    isActive = json['isActive'];
    admissionDate = json['admissionDate'];
    mobileNumber = json['mobileNumber'];
    currentStreet = json['currentStreet'];
    currentCity = json['currentCity'];
    currentState = json['currentState'];
    currentPincode = json['currentPincode'];
    currentCountry = json['currentCountry'];
    permanentStreet = json['permanentStreet'];
    permanentCity = json['permanentCity'];
    permanentState = json['permanentState'];
    permanentPincode = json['permanentPincode'];
    permanentCountry = json['permanentCountry'];
    sameAsCurrentAddress = json['sameAsCurrentAddress'];
    bloodGroup = json['bloodGroup'];
    fatherName = json['fatherName'];
    fatherOccupation = json['fatherOccupation'];
    fatherIncome = json['fatherIncome'];
    fatherContact = json['fatherContact'];
    motherName = json['motherName'];
    motherOccupation = json['motherOccupation'];
    motherIncome = json['motherIncome'];
    motherContact = json['motherContact'];
    guardianContact = json['guardianContact'];
    guardianName = json['guardianName'];
    guardianAddress = json['guardianAddress'];
    previousSchool = json['previousSchool'];
    previousGrade = json['previousGrade'];
    disabled = json['disabled'];
    allergicToSomething = json['allergicToSomething'];
    anyMeditationRegularly = json['anyMeditationRegularly'];
    transportId = json['transportId'];
    busId = json['busId'];
    busNo = json['busNo'];
    driverName = json['driverName'];
    driverContact = json['driverContact'];
    transportRequired = json['transportRequired'];
    transportRoute = json['transportRoute'];
    amount = json['amount'];
    hostelRequired = json['hostelRequired'];
    hostelFees = json['hostelFees'];
    religion = json['religion'];
    email = json['email'];
    password = json['password'];
    roles = json['roles'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['studentId'] = this.studentId;
    data['studentCode'] = this.studentCode;
    data['academicYear'] = this.academicYear;
    data['admissionNumber'] = this.admissionNumber;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['aadharNumber'] = this.aadharNumber;
    data['classId'] = this.classId;
    data['sectionId'] = this.sectionId;
    data['className'] = this.className;
    data['sectionName'] = this.sectionName;
    data['group'] = this.group;
    data['rollNo'] = this.rollNo;
    data['isActive'] = this.isActive;
    data['admissionDate'] = this.admissionDate;
    data['mobileNumber'] = this.mobileNumber;
    data['currentStreet'] = this.currentStreet;
    data['currentCity'] = this.currentCity;
    data['currentState'] = this.currentState;
    data['currentPincode'] = this.currentPincode;
    data['currentCountry'] = this.currentCountry;
    data['permanentStreet'] = this.permanentStreet;
    data['permanentCity'] = this.permanentCity;
    data['permanentState'] = this.permanentState;
    data['permanentPincode'] = this.permanentPincode;
    data['permanentCountry'] = this.permanentCountry;
    data['sameAsCurrentAddress'] = this.sameAsCurrentAddress;
    data['bloodGroup'] = this.bloodGroup;
    data['fatherName'] = this.fatherName;
    data['fatherOccupation'] = this.fatherOccupation;
    data['fatherIncome'] = this.fatherIncome;
    data['fatherContact'] = this.fatherContact;
    data['motherName'] = this.motherName;
    data['motherOccupation'] = this.motherOccupation;
    data['motherIncome'] = this.motherIncome;
    data['motherContact'] = this.motherContact;
    data['guardianContact'] = this.guardianContact;
    data['guardianName'] = this.guardianName;
    data['guardianAddress'] = this.guardianAddress;
    data['previousSchool'] = this.previousSchool;
    data['previousGrade'] = this.previousGrade;
    data['disabled'] = this.disabled;
    data['allergicToSomething'] = this.allergicToSomething;
    data['anyMeditationRegularly'] = this.anyMeditationRegularly;
    data['transportId'] = this.transportId;
    data['busId'] = this.busId;
    data['busNo'] = this.busNo;
    data['driverName'] = this.driverName;
    data['driverContact'] = this.driverContact;
    data['transportRequired'] = this.transportRequired;
    data['transportRoute'] = this.transportRoute;
    data['amount'] = this.amount;
    data['hostelRequired'] = this.hostelRequired;
    data['hostelFees'] = this.hostelFees;
    data['religion'] = this.religion;
    data['email'] = this.email;
    data['password'] = this.password;
    data['roles'] = this.roles;
    return data;
  }
}
