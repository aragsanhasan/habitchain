import '../models/item.dart';
import '../models/result.dart';
import '../utils/dates.dart';

Result evaluate(Item x, List<Item> all) {
  final gap = -daysUntil(x.date('done'));
  final target = x.number('target');
  if (gap > 1) return Result(0, 'Chain broken', ['Restart today with one small step']);
  final percent = target <= 0 ? 0 : (x.number('streak') / target * 100).round();
  return Result(percent, gap == 1 ? 'Do it today' : 'Safe', ['$percent% of the way to your target']);
}
