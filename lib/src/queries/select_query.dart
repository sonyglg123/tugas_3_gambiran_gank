import 'package:main/src/utils/logger.dart';

import '../core/query.dart';
import '../clauses/from_clause.dart';
import '../clauses/where_clause.dart';
import '../enums/sql_operator.dart';

class SelectQuery with Logger implements Query {
  FromClause? _from;
  WhereClause? _where;

  SelectQuery from(String tableName) {
    _from = FromClause(tableName);
    log('QUERY LOG', 'FROM table $tableName');
    return this;
  }

  SelectQuery where(String column, SqlOperator operator, dynamic value) {
    _where ??= WhereClause();
    _where!.addCondition(column, operator, value);
    log('QUERY LOG', 'WHERE condition: $column ${operator.symbol} $value');
    return this;
  }

  SelectQuery or() {
    if (_where == null) {
      throw StateError('Cannot use or() before adding a WHERE condition');
    }
    _where!.or();
    log('QUERY LOG', 'OR');
    return this;
  }

  SelectQuery and() {
    if (_where == null) {
      throw StateError('Cannot use and() before adding a WHERE condition');
    }
    _where!.and();
    log('QUERY LOG', 'AND');
    return this;
  }

  SelectQuery group(void Function(SelectQuery) groupBuilder) {
    _where ??= WhereClause();
    _where!.startGroup();
    groupBuilder(this);
    _where!.endGroup();
    return this;
  }

  @override
  String build() {
    if (_from == null) {
      throw StateError('FROM clause must be specified');
    }

    final parts = ['SELECT * ', _from!.build()];
    if (_where != null) {
      parts.add(_where!.build());
    }

    parts.add(';');

    log('QUERY LOG', 'build query: $parts');

    return parts.join('');
  }
}
