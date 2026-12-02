part of 'location.dart';

_Location _$LocationFromJson(Map<String, dynamic> json) => _Location(
  city: json['city'] as String? ?? 'Helena',
  zipcode: json['zipcode'] as String?,
);

Map<String, dynamic> _$LocationToJson(_Location instance) => <String, dynamic>{
  'city': instance.city,
  'zipcode': instance.zipcode,
};
