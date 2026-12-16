import '../models/field_spec.dart';
import '../models/item.dart';
import '../models/schema.dart';
import '../utils/dates.dart';

const _rows = <List<Object>>[
  ['Read 10 pages', 12, 30, 0],
  ['Exercise', 4, 21, -1],
  ['Meditate', 20, 21, 0],
  ['No sugar', 2, 14, -3],
];

List<Item> seedItems() => [
      for (var r = 0; r < _rows.length; r++)
        Item(id: 'seed-$r', values: {
          for (var i = 0; i < fields.length; i++)
            fields[i].key: fields[i].type == FieldType.date ? isoInDays(_rows[r][i] as int) : _rows[r][i],
        }),
    ];
