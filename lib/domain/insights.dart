import '../models/item.dart';
import '../utils/dates.dart';

List<String> insights(List<Item> all) {
  final alive = all.where((x) => daysUntil(x.date('done')) >= -1).length;
  final best = all.fold<num>(0, (t, x) => x.number('streak') > t ? x.number('streak') : t);
  return ['$alive active chain(s)', 'Longest streak: $best day(s)'];
}
