import 'field_spec.dart';

const fields = <FieldSpec>[
  FieldSpec('name', 'Habit', FieldType.text),
  FieldSpec('streak', 'Current streak', FieldType.number),
  FieldSpec('target', 'Target days', FieldType.number),
  FieldSpec('done', 'Last done', FieldType.date),
];
