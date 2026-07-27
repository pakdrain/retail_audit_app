class Divisondata{
  final List<Divisondataitem> items;

  Divisondata({required this.items});

  factory Divisondata.fromJson(Map<String, dynamic> json) {
    return Divisondata(
      items: (json['items'] as List)
          .map((item) => Divisondataitem.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class Divisondataitem{
  final String valueSetDescription;
  final String valueSetValue;

  Divisondataitem({
    required this.valueSetDescription,
    required this.valueSetValue,
  });

  factory Divisondataitem.fromJson(Map<String, dynamic> json) {
    return Divisondataitem(
      valueSetDescription: json['value_set_description'] ?? '',
      valueSetValue: json['value_set_value'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value_set_description': valueSetDescription,
      'value_set_value': valueSetValue,
    };
  }
}
