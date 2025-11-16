import '../core/query.dart';
import '../core/conditional.dart';
import '../enums/sql_logical.dart';
import '../enums/sql_operator.dart';
import 'condition.dart';

class WhereClause implements Query, Conditional {
  final List<String> _stack = [];

  void addCondition(String column, SqlOperator operator, dynamic value) {
    final condition = Condition(column, operator, value);
    _stack.add(condition.build());
  }

  void or() {
    _stack.add(SqlLogical.or.toString());
  }

  void and() {
    _stack.add(SqlLogical.and.toString());
  }

  void startGroup() {
    _stack.add('(');
  }

  void endGroup() {
    if (_stack.isEmpty) {
      throw StateError('No group to end');
    }
    _stack.add(')');
  }

  @override
  String build() {
    return buildCondition();
  }

  @override
  String buildCondition() {
    if (_stack.isEmpty) {
      return '';
    }
    return ' WHERE ${_stack.join(' ')}';
  }
}
