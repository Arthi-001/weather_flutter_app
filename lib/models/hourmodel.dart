class HourModel {
  final String time;
  final String icon;

  HourModel({
    required this.time,
    required this.icon,
  });

  factory HourModel.fromJson(Map<String, dynamic> json) {
    return HourModel(
      time: json["time"],
      icon: json["condition"]["icon"],
    );
  }
}